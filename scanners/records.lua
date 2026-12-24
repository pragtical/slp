---Line-oriented declarations. The native lexer decides where comments,
---code and strings start. Match only records beginning at a visible token.

local M = {}

---Complete a whole word only in designated positions on a line. The
---caller supplies a one-character Lua pattern and the valid left contexts.
---@param character string
---@param contexts table
---@param minimum integer
function M.word_site(character, contexts, minimum)
  local prefix, suffix = "(" .. character .. "+)$", "^" .. character .. "*()"
  ---@param doc core.doc
  ---@param line integer
  ---@param col integer
  ---@param blocked? boolean
  return function(_, _, doc, line, col, _, blocked)
    if blocked then return end
    local text = doc.lines[line]
    local partial = text:sub(1, col - 1):match(prefix)
    if not partial or #partial < minimum then return end
    local before = text:sub(1, col - 1 - #partial)
    for _, pattern in ipairs(contexts) do
      if before:match(pattern) then
        return { partial = partial, stop = text:match(suffix, col) }
      end
    end
  end
end

local styles = {
  shell = {
    { "function", "^function%s+()([%w_.%-]+)" },
    { "function", "^()([%w_.%-]+)%s*%(%s*%)" },
    { "variable", "^%w+%s+()([%w_]+)=" },
    { "variable", "^()([%w_]+)=" },
  },
  lisp = {
    { "function", "^%(%s*=%s+()([^%s%)]+)%s+%(fn" },
    { "variable", "^%(%s*=%s+()([^%s%)]+)" },
    { "function", "^%(%s*defn?%-?%s+()([^%s%[%]()]+)" },
    { "function", "^%(%s*fn%s+()([^%s%[%]()]+)" },
    { "function", "^%(%s*define%s+%(?()([^%s%[%]()]+)" },
    { "macro", "^%(%s*defmacro%s+()([^%s%[%]()]+)" },
    { "namespace", "^%(%s*ns%s+()([^%s%)]+)" },
    { "variable", "^%(%s*local%s+()([^%s%)]+)" },
  },
}

local Fences = require "plugins.slp.scanners.fences"
local Tree = require "plugins.slp.scanners.structured"

---Emit matching records with the configured hierarchy and source ranges.
---@param s slp.scanner
---@param spec table
function M.extract(s, spec)
  local style, patterns = spec.style, spec.records or styles[spec.style] or {}
  if spec.extra_records then
    local combined = {}
    for _, rule in ipairs(spec.extra_records) do
      combined[#combined + 1] = rule
    end
    for _, rule in ipairs(patterns) do
      combined[#combined + 1] = rule
    end
    patterns = combined
  end
  local levels, blocks = spec.levels, spec.record_blocks
  local stack, skipped, parent = {}, 0
  local last, pending, start, after, fence
  ---Place a record at its declared nesting level.
  ---@param tag slp.tag
  ---@param level? integer
  ---@param path? string
  local function push(tag, level, path)
    if #stack == Tree.limit then
      skipped = skipped + 1
      return
    end
    stack[#stack + 1] =
      { tag = tag, parent = parent, level = level, path = path }
    -- A qualified section already includes its ancestors in the name.
    parent = path and { name = tag.name, kind = tag.kind, depth = tag.depth }
      or tag
      or parent
  end
  ---Close the active section at this boundary.
  ---@param token slp.token
  ---@param before? boolean|slp.token
  local function close(token, before)
    if skipped > 0 then
      skipped = skipped - 1
      return
    end
    local frame = stack[#stack]
    if not frame then return end
    if before then
      Tree.finish(s, frame.tag, token)
    elseif frame.tag then
      frame.tag.last, frame.tag.stop = token.line, token.col + #token.text
    end
    stack[#stack], parent = nil, frame.parent
  end
  ---Match the line against the configured record patterns.
  ---@param t slp.token
  ---@param text string
  local function record(t, text)
    for _, rule in ipairs(patterns) do
      local pos, value, params = (s.rules.fold and text:lower() or text):match(
        rule[2]
      )
      if value and #value <= 256 and value:find("%S") then
        local kind = rule[1]
        local name = {
          text = text:sub(pos, pos + #value - 1),
          line = t.line,
          col = t.col + pos - 1,
        }
        local tag
        if levels or blocks then
          local level, path = levels and levels[kind]
          if type(level) == "function" then
            level, path = level(text, name.text)
          end
          if level then
            while #stack > 0 do
              local top = stack[#stack]
              if
                top.level < level
                and (
                  not path
                  or top.path
                    and path:sub(1, #top.path + 1) == top.path .. "."
                )
              then
                break
              end
              close(t, true)
            end
          end
          if skipped == 0 then tag = Tree.emit(s, parent, name, kind) end
          if not tag then return end
          tag.last, tag.stop = t.line, #s.lines[t.line] + 1
          if level then push(tag, level, path) end
        else
          tag = s:emit(name, kind)
        end
        if params and #params <= 512 then tag.signature = params end
        if blocks and blocks.prepare then blocks.prepare(s, tag) end
        return tag
      end
    end
  end
  while s:peek() ~= s.eof do
    local t = s:take()
    local first = t.line ~= last
    local continued = first
      and pending
      and blocks
      and not blocks.emit_open
      and t.text == blocks.open
    if first and not continued then pending = nil end
    if first and spec.embeddings and spec.embeddings.fences then
      local line = s.lines[t.line]
      local inside = fence
      if not fence then
        fence = Fences.open(spec.embeddings, line)
      elseif line:match(fence.close) then
        fence = nil
      end
      if inside or fence then
        while s:peek().line == t.line do
          s:take()
        end
        first = false
      end
    end
    local ending = blocks
      and (
        t.text == blocks.close
        or first
          and blocks.end_pattern
          and s.lines[t.line]:match(blocks.end_pattern, t.col)
      )
    if ending then
      close(t)
      pending = nil
    elseif
      first and not continued
      or after
      or blocks and blocks.emit_open and t.text == blocks.open
    then
      local text = s.lines[t.line]:sub(t.col, t.col + 2048)
      pending, start = record(t, text), t
      if
        style == "shell"
        and text:match("^[%a_][%w_%-]*%s")
        and t.text ~= "source"
      then
        s:reference(t)
      end
    elseif t.role == "name" and s:peek().text == "(" then
      s:reference(t)
    end
    -- A sibling can start on the same line as the preceding block's end.
    after = ending and blocks.close ~= nil
    if blocks and not ending then
      if
        t.text == blocks.open
        or first
          and blocks.start_pattern
          and s.lines[t.line]:match(blocks.start_pattern, t.col)
      then
        if pending and blocks.label then
          local stop = t.line == start.line and blocks.open and t.col - 1
            or #s.lines[start.line]
          if stop - start.col < 512 then
            local text =
              s.lines[start.line]:sub(start.col, stop):gsub("%s+$", "")
            local label = text:match(blocks.label)
            if label and label ~= pending.name then
              pending.outline = { name = label }
            end
          end
        end
        push(pending)
        pending, after = nil, blocks.open ~= nil
      elseif t.text == blocks.separator then
        pending, after = nil, true
      end
    end
    last = t.line
  end
  for _, frame in ipairs(stack) do
    Tree.finish(s, frame.tag)
  end
end

return M
