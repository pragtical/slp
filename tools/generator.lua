---Shared by maintenance commands run with Pragtical from any directory.

local core = require "core"
local common = require "core.common"
local process = require "process"
local Documentation = require "plugins.slp.protocol.documentation"
local Interfaces = require "plugins.slp.libraries.interfaces"
local Scanner = require "plugins.slp.scanners.scanner"

local tools =
  common.dirname(system.absolute_path(debug.getinfo(1, "S").source:sub(2)))
local root = common.dirname(tools)
local storage = dofile(root .. "/index/storage.lua")
local generator = { tools = tools, languages = root .. "/languages" }

---Pass script arguments to the generator and report failures to the shell.
---@param fn function
function generator.main(fn)
  -- 'run' normally evaluates every positional argument as a separate script.
  -- Consume our arguments here, then exit with a useful status for automation.
  local script = debug.getinfo(2, "S").source:sub(2)
  local args, found = {}, false
  for _, value in ipairs(ARGS) do
    if found then
      args[#args + 1] = value
    elseif value == script then
      found = true
    end
  end
  local ok, err = pcall(function()
    assert(found, "Run this script with pragtical run")
    fn(args)
  end)
  if not ok then io.stderr:write(tostring(err), "\n") end
  os.exit(ok and 0 or 1)
end

---Read the complete input or report the path that could not be opened.
---@param path string
function generator.read(path)
  local file = assert(io.open(path, "rb"))
  local text, err = file:read("*a")
  file:close()
  return assert(text, err)
end

---Publish complete files only. Keep modification times stable on a no-op.
---@param path string
---@param text string
function generator.write(path, text)
  if system.get_file_info(path) and generator.read(path) == text then return end
  local tmp =
    core.temp_filename(".tmp", common.dirname(common.normalize_path(path)))
  local file = assert(io.open(tmp, "wb"))
  local ok, err = file:write(text)
  local closed, reason = file:close()
  if ok and closed then
    ok, err = storage.replace(tmp, path)
  end
  if not ok or not closed then
    os.remove(tmp)
    error(err or reason)
  end
end

---Drain stdout while the SDK runs, including bytes buffered after exit.
---Inherit stderr so compiler messages cannot contaminate machine output.
---@param ... string
function generator.run(...)
  local command = { ... }
  local p, err = process.start(command, {
    stdin = process.REDIRECT_DISCARD,
    stderr = process.REDIRECT_PARENT,
  })
  if not p then error(command[1] .. ": " .. err) end
  local chunks = {}
  while true do
    local chunk, message = p:read_stdout(65536)
    if not chunk then
      if message then error(command[1] .. ": " .. message) end
      break
    end
    if #chunk > 0 then
      chunks[#chunks + 1] = chunk
    else
      system.sleep(0.002)
    end
  end
  local status = assert(p:wait(process.WAIT_INFINITE))
  if status ~= 0 then error(command[1] .. " exited with status " .. status) end
  return (table.concat(chunks):gsub("\r\n", "\n"))
end

---Return sorted keys so output order is reproducible.
---@param map table
function generator.keys(map)
  local keys = {}
  for name in pairs(map) do
    keys[#keys + 1] = name
  end
  table.sort(keys)
  return keys
end

---Compare with names supplied independently of the bundled declarations.
---Consume exact signatures first so a name-only expectation can still
---match a different overload. Repeated lines require distinct matches.
---@param text string
function generator.inventory(text)
  local wanted, remaining = {}, 0
  for line in text:gmatch("[^\r\n]+") do
    local key = line:match("^%s*(.-)%s*$")
    if key ~= "" then
      wanted[key] = (wanted[key] or 0) + 1
      remaining = remaining + 1
    end
  end
  assert(remaining > 0, "Empty reference inventory")
  ---Consume one occurrence so identical overloads remain distinct.
  ---@param key? string
  local function consume(key)
    if not key or not wanted[key] then return false end
    local count = wanted[key] - 1
    wanted[key] = count > 0 and count or nil
    remaining = remaining - 1
    return true
  end
  ---Check the qualified declaration against the requested inventory.
  ---@param tag slp.tag
  local function include(tag)
    local name = (tag.scope and tag.scope .. "." or "") .. tag.name
    if tag.signature and consume(name .. tag.signature) then return end
    consume(name)
  end
  return include, function() return remaining, wanted end
end

local Writer = dofile(tools .. "/interfaces.lua")

---Preserve supplemental descriptions in the stubs themselves. Match both
---the enclosing type and the entire declaration in the same source file.
---@param path string
---@param source string
---@param syntax table
function generator.preserve(path, source, syntax)
  if not syntax or not system.get_file_info(path) then return source end
  local previous = generator.read(path)
  if previous == source then return source end
  local reader = require "plugins.slp.scanners.interface"
  -- Different constraints or target platforms can give several overloads
  -- the same rendered signature. Preserve their order within that group.
  local occurrences = {}
  ---Distinguish repeated signatures by scope and occurrence number.
  ---@param tag slp.tag
  ---@param lines string[]
  local function key(tag, lines)
    local text = (tag.scope or "") .. "\n" .. lines[tag.line]
    occurrences[text] = (occurrences[text] or 0) + 1
    return text .. occurrences[text]
  end
  local old, lines = Scanner.lines(previous), Scanner.lines(source)
  local docs = {}
  for _, tag in ipairs(reader.scan(syntax, path, old)) do
    local id = key(tag, old)
    if Documentation.has_summary(tag.documentation) then
      docs[id] = tag.documentation:match("^%s*(.-)%s*$")
    end
  end
  occurrences = {}
  for _, tag in ipairs(reader.scan(syntax, path, lines)) do
    local prose = docs[key(tag, lines)]
    if prose and not Documentation.has_summary(tag.documentation) then
      local line = lines[tag.line]
      local indent = line:match("^[ \t]*")
      local block = syntax.block
      for _, variant in ipairs(syntax.blocks or {}) do
        if variant.kind == tag.kind then block = variant end
      end
      if block and block.after then indent = indent .. "  " end
      local leader = indent .. (syntax.comment and syntax.comment .. " " or "")
      if block and not block.after then leader = leader .. "  " end
      local note = leader .. prose:gsub("\n", "\n" .. leader) .. "\n"
      -- Parameter-only comments still carry useful metadata. Place the
      -- summary above the annotations in that same comment.
      if block and not block.after and tag.parameters then
        for i = tag.line - 1, 1, -1 do
          if lines[i]:match("^%s*(.-)%s*$") == block[1] then
            lines[i] = lines[i] .. note
            note = nil
            break
          end
        end
      end
      if note then
        if block then
          note = indent
            .. block[1]
            .. "\n"
            .. note
            .. indent
            .. block[2]
            .. "\n"
        end
        lines[tag.line] = block and block.after and line .. note or note .. line
      end
    end
  end
  return table.concat(lines)
end

---Build a comparison key for a declaration in an inventory.
---@param entry table
local function identity(entry)
  -- Two modules can use the same short name, e.g. html/template and
  -- text/template. Never carry prose between unrelated import paths.
  local required = entry.extra.requires
  return table.concat({
    required and required.module or "",
    entry.scope or "",
    entry.name,
    entry.signature or "",
    entry.typeref or "",
    entry.inherits or "",
  }, "\n")
end

---Refresh only the files produced by this SDK. Leave other modules alone.
---Keep manually edited descriptions when the exact overload is regenerated.
---@param key string
---@param symbols table
function generator.catalog(key, symbols)
  local Languages = require "plugins.slp.protocol.languages"
  local Definitions = require "plugins.slp.protocol.definitions"
  Languages.configure(assert(Definitions.load()))
  local spec =
    generator.read(generator.languages .. "/" .. key .. "/definitions.lua")
  local language = assert(spec:match('%["language"%]%s*=%s*"([^"]+)"'))
  local syntax = Languages.rules_for(language).interface
  local dir = generator.languages .. "/" .. key .. "/libraries/stdlib"
  if not system.get_file_info(dir) then assert(common.mkdirp(dir)) end
  local docs = {}
  for _, file in ipairs(system.list_dir(dir)) do
    if Interfaces.annotated(file, language, "bundled") then
      local lines = Scanner.lines(generator.read(dir .. "/" .. file))
      for _, entry in
        ipairs(Interfaces.scan(language, file, lines, nil, "bundled"))
      do
        docs[identity(entry)] = entry.documentation
      end
    end
  end
  local entries = Writer.flatten(symbols)
  assert(#entries > 0, "SDK returned no declarations")
  for _, entry in ipairs(entries) do
    local previous = docs[identity(entry)]
    if
      Documentation.has_summary(previous)
      and (
        syntax and syntax.preserve_documentation
        or not Documentation.has_summary(entry.documentation)
      )
    then
      entry.documentation = previous
    end
  end
  local files = Writer.files(syntax, entries)
  for file, text in pairs(files) do
    -- A source reader can normalize nested names differently from the SDK.
    -- Match those declarations again using their rendered spelling.
    if syntax and syntax.comment and syntax.finish then
      local rendered = generator.preserve(dir .. "/" .. file, text, syntax)
      files[file] = rendered
    end
    Interfaces.scan(language, file, Scanner.lines(files[file]), nil, "bundled")
  end
  for file, text in pairs(files) do
    generator.write(dir .. "/" .. file, text)
  end
  print(key, #entries)
end

return generator
