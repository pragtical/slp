---Command invocation is a presentation and completion policy. Keep the
---scanner's signature intact for navigation and declaration matching.

local Documentation = require "plugins.slp.protocol.documentation"
local Languages = require "plugins.slp.protocol.languages"

local Commands = {}

---Check whether a top-level declaration uses this command syntax.
---@param spec table
---@param tag slp.tag
function Commands.applicable(spec, tag)
  return tag and not tag.scope and spec.kinds[tag.kind]
end

---Format a command's usage with its switches and positional arguments.
---@param tag slp.tag
---@param query? slp.query
function Commands.usage(tag, query)
  local language = tag.language or query and query.language
  local spec = Languages.rules_for(language).commands
  if not spec or not Commands.applicable(spec, tag) then return end
  local custom = spec.usage and spec.usage(tag, query and query.doc)
  if custom then return custom end
  if tag.annotated and tag.declaration then return tag.declaration end
  local args = tag.signature and tag.signature:match("^%((.*)%)$")
  if args and args ~= "" then
    return tag.name .. " " .. args:gsub(",%s*", " ")
  end
  return tag.name
end

---Split only the current command. Quoted or escaped separators are data.
---Keep byte offsets so accepting a switch can replace its suffix too.
---@param spec table
---@param text string
---@param col integer
---@param start? integer|false
local function words(spec, text, col, start)
  local args, first, quote = {}, nil, nil
  local i = start or 1
  while i < col do
    local c = text:sub(i, i)
    if c == spec.escape and (not quote or quote ~= spec.literal) then
      first = first or i
      i = i + 1
      if i >= col then return end
    elseif quote then
      if quote == c then quote = nil end
    elseif spec.quotes and spec.quotes[c] then
      first, quote = first or i, c
    elseif spec.separators[c] then
      args, first = {}, nil
    elseif c:find("%s") then
      if first then
        args[#args + 1] = text:sub(first, i - 1)
        first = nil
      end
    else
      first = first or i
    end
    i = i + 1
  end
  if quote then return end
  return args, text:sub(first or col, col - 1)
end

---Locate the command word and the first argument after any wrappers.
---@param spec table
---@param args string[]
---@param doc? core.doc
local function invocation(spec, args, doc)
  local name, first
  if spec.command then
    name, first = spec.command(args, doc)
  else
    name = args[1]
  end
  if not name or #name > 128 then return end
  return spec.fold and name:lower() or name, first or 2
end

---Record only literal first arguments and switch spellings, never their
---values, raw command lines, paths or quoted/interpolated strings.
---@param spec table
---@param text string
---@param line integer
---@param examples table
function Commands.observe(spec, text, line, examples)
  if #text > 4096 then return end
  local args = words(spec, text .. " ", #text + 2)
  if not args or #args < 2 then return end
  local name, first = invocation(spec, args)
  if not name or not name:match("^[%a_][%w_%-]*$") or not args[first] then
    return
  end
  local group = examples[name] or {}
  local sub = args[first]:match("^[%a][%w_%-]*$")
  if sub and #sub > 64 then return end
  if not sub then
    local flag = args[first]:match("^([^=]+)")
    if not flag or not flag:match(spec.option) then return end
  end
  ---Remember a literal command argument under its subcommand.
  ---@param parent? string
  ---@param spelling string
  local function add(parent, spelling)
    if #group >= 64 then return end
    for _, example in ipairs(group) do
      if example.parent == parent and example.spelling == spelling then
        return
      end
    end
    group[#group + 1] = { parent = parent, spelling = spelling, line = line }
    examples[name] = group
  end
  if sub then add("", sub) end
  for i = first, #args do
    local word = args[i]
    if word == spec.terminator then break end
    local flag = word:match("^([^=]+)")
    if flag and #flag <= 64 and flag:match(spec.option) then
      add(sub or "", flag)
    end
  end
end

---Collect command examples from the current document and the project index.
---@param index slp.index
---@param doc core.doc
---@param line integer
---@param name string
---@param spec table
local function observed(index, doc, line, name, spec)
  local groups, flags = {}, {}
  ---Collect an observed option or subcommand and keep its source location.
  ---@param parent? string
  ---@param spelling string
  ---@param path string
  ---@param row integer
  local function visit(parent, spelling, path, row)
    if doc.abs_filename == path and row == line then return end
    local desc = "Used in this project at `"
      .. (path:match("[^/\\]+$") or path)
      .. ":"
      .. row
      .. "`."
    if parent == "" and not spelling:match(spec.option) then
      groups[spelling] = groups[spelling] or { description = desc }
    elseif parent == "" then
      flags[spelling] = desc
    else
      local group = groups[parent] or { description = desc }
      group.options = group.options or {}
      group.options[spelling] = desc
      groups[parent] = group
    end
  end
  for path, file in pairs((index.live or index).files) do
    if type(path) == "string" and file.commands then
      for _, item in ipairs(file.commands[name] or {}) do
        visit(item.parent, item.spelling, path, item.line)
      end
    end
  end
  for _, reader in pairs(index.readers) do
    reader:command_examples(name, visit)
  end
  if next(groups) or next(flags) then
    return {
      name = name,
      language = Languages.detect(doc),
      kind = "function",
      options = flags,
      subcommands = groups,
    }
  end
end

---Show where a command was used even when no interface documents it.
---A declaration, imported help page or standard command always wins.
---@param spec table
---@param index slp.index
---@param doc core.doc
---@param line integer
---@param partial string
---@param items table
---@param inventory? table
function Commands.names(spec, index, doc, line, partial, items, inventory)
  local prefix = spec.fold and partial:lower() or partial
  local language = Languages.detect(doc)
  ---Offer project usage as a fallback for a missing command description.
  ---@param name? string
  ---@param path string
  ---@param row? integer
  local function offer(name, path, row)
    if items[name] or path == doc.abs_filename and row == line then return end
    local source = path:match("[^/\\]+$") or path
    items[name] = {
      tag = { name = name, kind = "command" },
      desc = Documentation.code(language, name)
        .. "\n\nUsed in this project at `"
        .. source
        .. ":"
        .. row
        .. "`.",
      rank = 80,
    }
  end
  if spec.observe then
    for path, file in pairs((index.live or index).files) do
      if type(path) == "string" and file.commands then
        for name, examples in pairs(file.commands) do
          if name:sub(1, #prefix) == prefix then
            offer(name, path, examples[1].line)
          end
        end
      end
    end
    for _, reader in pairs(index.readers) do
      reader:command_names(prefix, offer)
    end
  end
  if not spec.path or not inventory then return end
  local needle = prefix:lower()
  local bucket = inventory.names[needle:sub(1, 1)] or {}
  local matches = {}
  for name in pairs(bucket) do
    if name:sub(1, #needle):lower() == needle then
      matches[#matches + 1] = name
    end
  end
  -- Select short prefixes in the same order as the popup, keeping
  -- exact matches and project symbols even for crowded PATHs.
  table.sort(matches, function(a, b)
    if #a ~= #b then return #a < #b end
    return a < b
  end)
  for i = 1, math.min(#matches, 512) do
    local name = matches[i]
    local item = items[name]
    if not item then
      item = {
        tag = { name = name, kind = "command" },
        desc = Documentation.code(language, name),
        rank = 75,
      }
      items[name] = item
    end
    if item.tag.kind == "command" then
      item.desc = item.desc
        .. "\n\nCommand on `PATH`\n\n"
        .. Documentation.code(nil, bucket[name])
    end
  end
end

---Case-insensitive packages use a bounded SQLite lookup. Never enumerate
---a project's symbol table or the contents of other command libraries.
---@param index? slp.index
---@param name string
---@param spec table
---@param path? string|core.doc
local function declarations(index, name, spec, path)
  if not index then return {} end
  local result, priority = {}, 0
  ---Merge choices from one command declaration.
  ---@param entries table
  local function collect(entries)
    for tag in pairs(entries or {}) do
      if
        (not tag.library or tag.interface)
        and Commands.applicable(spec, tag)
        and (tag.access ~= "local" or tag.path == path)
      then
        local rank = tag.user and 3 or path and tag.path == path and 2 or 1
        if rank > priority then
          result, priority = {}, rank
        end
        if rank == priority then result[#result + 1] = tag end
      end
    end
  end
  if spec.fold then
    local live = index.live or index
    for spelling in pairs(live.prefixes[name:sub(1, 2)] or {}) do
      if spelling:lower() == name then collect(live.names[spelling]) end
    end
    for _, reader in pairs(index.readers) do
      collect(reader:bucket("folded", name))
    end
  else
    collect(index.names[name])
  end
  return result
end

---Resolve the active command, its argument position and valid options.
---@param spec table
---@param index slp.index
---@param doc core.doc
---@param line integer
---@param col integer
---@param library? slp.index
---@param help? boolean|table
---@param inventory? table
---@param field? boolean|table
function Commands.site(
  spec,
  index,
  doc,
  line,
  col,
  library,
  help,
  inventory,
  field
)
  if field ~= nil and not (field and field.commands) then return end
  if col > 4096 then return end
  local text = doc.lines[line]
  -- Start inside the substitution, leaving outer quotes and arguments
  -- behind. Keep the original line for suffix replacement and navigation.
  local start = field and math.max(1, col - #field.body)
  local args, partial = words(spec, text, col, start)
  if not args then return end
  if not help and partial:match("^[%w_][%w_%.%+%-]*$") then
    args[#args + 1] = partial
    local _, first = invocation(spec, args, doc)
    args[#args] = nil
    if first == #args + 2 or #args == 0 then
      return {
        command = true,
        nested = field ~= nil,
        partial = partial,
        stop = text:match(spec.suffix, col) or col,
      }
    end
  end
  if #args == 0 then return end
  local option = partial:match(spec.option)
  local name, first = invocation(spec, args, doc)
  if not name then return end
  ---Normalize a command spelling under the package's case policy.
  ---@param value string
  local function normalize(value) return spec.fold and value:lower() or value end
  if
    not help
    and not option
    and (#args >= first or not partial:match("^[%w_%-]*$"))
  then
    return
  end
  local used, subcommand = {}, nil
  for i = first, #args do
    local word = args[i]
    if word == spec.terminator then return end
    if i == first then subcommand = normalize(word) end
    used[normalize(word)] = true
  end
  local tags = declarations(index, name, spec, doc.abs_filename)
  if #tags == 0 then tags = declarations(library, name, spec) end
  local waiting
  if
    spec.external
    and (
      #tags == 0
      or tags[1].interface and not tags[1].user and tags[1].provider
    )
  then
    local bucket = inventory and inventory.names[name:sub(1, 1):lower()]
    local installed
    installed, waiting = spec.external(name, doc, bucket and bucket[name])
    if installed then tags[#tags + 1] = installed end
  end
  if #tags == 0 and spec.observe then
    tags[1] = observed(index, doc, line, name, spec)
  end
  if #tags == 0 then return nil, option, waiting end
  local items, best, summary = {}, nil, nil
  local needle = normalize(partial)
  local prefix = tags[1].name
  ---Keep the most relevant explanation for each offered flag.
  ---@param flag string
  ---@param description? string
  ---@param rank? integer
  ---@param kind? string
  local function offer(flag, description, rank, kind)
    local key = normalize(flag)
    if used[key] or key:sub(1, #needle) ~= needle then return end
    if items[flag] and items[flag].rank >= (rank or 100) then return end
    items[flag] = {
      tag = { kind = kind or "option" },
      desc = Documentation.code(tags[1].language, prefix .. " " .. flag)
        .. "\n\n"
        .. Documentation.markdown(description),
      rank = rank or 100,
    }
    if key == needle then summary = description end
  end
  for _, tag in ipairs(tags) do
    if not best or tag.signature and not best.signature then best = tag end
    prefix = tag.name
    if option or help then
      local handled = spec.options and spec.options(tag, doc, used, offer)
      if not handled then
        for flag, description in pairs(tag.options or {}) do
          offer(flag, description)
        end
      end
    end
    local selected = subcommand
    if
      selected
      and selected:match(spec.option)
      and tag.subcommands
      and not tag.subcommands[selected]
    then
      -- A global switch and its operand can precede the action name.
      -- Give an explicit switch mode priority over later operands.
      for i = first + 1, #args do
        local key = normalize(args[i])
        if tag.subcommands[key] then
          selected = key
          break
        end
      end
    end
    for spelling, group in pairs(tag.subcommands or {}) do
      if not selected and not (tag.options and tag.options[spelling]) then
        offer(spelling, group.description, 150, "subcommand")
      elseif normalize(spelling) == selected then
        prefix = tag.name .. " " .. spelling
        for flag, description in pairs(group.options or {}) do
          offer(flag, description, 120)
        end
        prefix = tag.name
      end
    end
  end
  if not help and not next(items) and not option then
    return nil, nil, waiting
  end
  return {
    partial = partial,
    stop = text:match(spec.suffix, col) or col,
    items = items,
    usage = Commands.usage(best, { doc = doc }),
    summary = summary,
  },
    not next(items) and option,
    waiting
end

return Commands
