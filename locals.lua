local Locals = {}
local Flow = require "plugins.slp.flow"

-- Preserve byte offsets for signature help. A comma inside a type argument,
-- a callback signature or a quoted default does not begin a new parameter.
function Locals.parameters(args, visit)
  if
    not args
    or #args > 4096
    or args:sub(1, 1) ~= "("
    or args:sub(-1) ~= ")"
  then
    return
  end
  local start, depth, quote, escaped = 2, 0
  for i = start, #args do
    local ch = args:sub(i, i)
    if escaped then
      escaped = false
    elseif quote then
      if ch == "\\" then
        escaped = true
      elseif ch == quote then
        quote = nil
      end
    elseif ch == "'" or ch == '"' or ch == "`" then
      quote = ch
    elseif ch:find("[({%[<]") then
      depth = depth + 1
    elseif depth > 0 and ch:find("[)}%]>]") then
      depth = depth - 1
    elseif depth == 0 and (ch == "," or i == #args) then
      local param = args:sub(start, i - 1)
      local offset, text = param:match("^%s*()(%S.-)%s*$")
      if text and text ~= "void" and visit(text, start + offset - 1) then
        return
      end
      start = i + 1
    end
  end
end

-- A completion can run between an edit and the next workspace tick. Reuse
-- token rows for a small document and keep this snapshot out of the index.
-- Larger files retain the last asynchronous result until the worker catches up.
function Locals.current(file, doc)
  if not file or not file.buffer or not file.change_id then return file end
  local id = doc:get_change_id()
  if id == file.change_id or #(doc.slp_source or doc).lines > 350 then
    return file
  end
  if file.snapshot and file.snapshot.change_id == id then
    return file.snapshot
  end
  local size = 0
  for _, text in ipairs(doc.lines) do
    size = size + #text
    if size > 16384 then return file end
  end
  local scanner = require "plugins.slp.scanner"
  local tags, refs, locals, imports = scanner.scan(
    file.language,
    doc.lines,
    doc.slp_rows,
    nil,
    { path = file.path }
  )
  for _, tag in ipairs(locals) do
    tag.path, tag.language = file.path, file.language
  end
  -- Top-level reassignments need the same fresh view as function locals.
  -- An empty list masks a binding removed since the last workspace scan.
  local variables = {}
  for _, tag in ipairs(file.tags) do
    if tag.kind == "variable" and not tag.scope then
      variables[tag.name] = {}
    end
  end
  for _, tag in ipairs(tags) do
    tag.path, tag.language = file.path, file.language
    if tag.kind == "variable" and not tag.scope then
      local writes = variables[tag.name] or {}
      writes[#writes + 1] = tag
      variables[tag.name] = writes
    end
  end
  file.snapshot = {
    change_id = id,
    path = file.path,
    buffer = true,
    language = file.language,
    tags = tags,
    references = refs,
    locals = locals,
    imports = imports,
    variables = variables,
  }
  return file.snapshot
end

-- Only live file assignments can supply a sigiled receiver outside a
-- callable. Build this small lookup lazily and discard it with the scan.
function Locals.file_writes(file, name, line, col)
  if not file or not file.buffer then return end
  if not file.variable_writes then
    local writes = {}
    for _, tag in ipairs(file.tags) do
      if tag.kind == "variable" then
        local group = writes[tag.name] or {}
        group[#group + 1] = tag
        writes[tag.name] = group
      end
    end
    file.variable_writes = writes
  end
  local group = file.variable_writes[name]
  if group then return Flow.reaching(group, line, col) end
end

-- A loop binding is declared in its header but may take effect only in
-- the body. In between, reads still select the enclosing binding.
function Locals.in_scope(tag, line, col)
  if
    tag.body_line
    and (line < tag.body_line or line == tag.body_line and col < tag.body_col)
  then
    return line == tag.line and col >= tag.col and col < tag.col + #tag.name
  end
  return (tag.line < line or tag.line == line and tag.col <= col)
    and (
      not tag.last
      or line < tag.last
      or line == tag.last and col < (tag.stop or math.huge)
    )
end

-- Nearby completions share the same small set of possible bindings. Cache
-- candidates only. The exact line, column, shadowing and branch selection
-- still belong to each lookup.
local function candidates(file, line)
  local tags, locals = file.tags, file.locals or {}
  if #tags + #locals < 1024 then return tags, locals end
  local window = file.scope_window
  if window and line >= window.first and line <= window.last then
    return window.owners, window.locals
  end
  local first, last = line - 32, line + 32
  local owners, bindings = {}, {}
  for _, tag in ipairs(tags) do
    if tag.line > last then break end
    if tag.signature and (not tag.last or tag.last >= first) then
      owners[#owners + 1] = tag
    end
  end
  for _, tag in ipairs(locals) do
    if tag.line <= last and (not tag.last or tag.last >= first) then
      bindings[#bindings + 1] = tag
    end
  end
  file.scope_window = {
    first = first,
    last = last,
    owners = owners,
    locals = bindings,
  }
  return owners, bindings
end

function Locals.visible(file, doc, line, col)
  if not file or not file.buffer then return end
  file = Locals.current(file, doc)
  local names, owner, branches = {}, nil, {}
  local tags, locals = candidates(file, line)
  for _, tag in ipairs(tags) do
    if tag.line > line then break end
    if tag.signature and Locals.in_scope(tag, line, col) then owner = tag end
  end
  for _, tag in ipairs(locals) do
    if Locals.in_scope(tag, line, col) then
      if tag.kind == "variable" and tag.branch then
        local writes = branches[tag.name]
        if not writes then
          writes = { names[tag.name] }
          branches[tag.name] = writes
        end
        writes[#writes + 1] = tag
      else
        branches[tag.name] = nil
      end
      names[tag.name] = tag
    end
  end
  for name, writes in pairs(branches) do
    branches[name] = Flow.reaching(writes, line, col)
    names[name] = branches[name][1]
  end
  if
    owner
    and owner.implicit
    and owner.receiver
    and not names[owner.receiver]
  then
    names[owner.receiver] = {
      name = owner.receiver,
      kind = "parameter",
      typeref = owner.scope,
      path = file.path,
      language = file.language,
      line = owner.line,
      col = owner.col,
    }
  end
  return names, owner, branches
end

return Locals
