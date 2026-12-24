---Library inputs are source text. Only bundled rules may supply a parser.

local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"

local Interfaces = {}

---Identify an annotated interface using its path, language and origin.
---@param path string
---@param language string
---@param origin? table|string
function Interfaces.annotated(path, language, origin)
  if path:match("%.api$") then return true end
  if origin ~= "bundled" then return false end
  local syntax = Languages.rules_for(language).interface
  if not syntax then return false end
  local matches = path:sub(-#syntax.extension - 1) == "." .. syntax.extension
  return matches, matches and syntax
end

---The worker has already read the source. Reconstruct the import spelling
---from its filename for both freshly scanned and cached library records.
---@param file slp.file
---@param root string
---@param source table
---@param catalog string
function Interfaces.describe(file, root, source, catalog)
  local annotated, syntax =
    Interfaces.annotated(file.path, source.language, source.origin)
  file.annotated = annotated
  file.language = catalog
  file.interface = file.path:sub(#root + 2):gsub("\\", "/")
  file.library = file.interface:match("^[^/]+")
  file.user = source.origin == "user"
  if syntax and (syntax.requirement or syntax.module_file) then
    local reader = require "plugins.slp.scanners.interface"
    local required = reader.file_requirement(syntax, file.path)
    if required then
      file.import_name = required.module
      if source.language ~= catalog then
        file.import_aliases = required.alternatives
      end
    end
  end
end

---Append a repeated annotation without replacing previous values.
---@param item table
---@param key string
---@param value string|table
local function append(item, key, value)
  item[key] = item[key] or {}
  table.insert(item[key], value)
end

---Apply one supported annotation to the current symbol.
---@param tag slp.tag
---@param key string
---@param value string
local function attribute(tag, key, value)
  local extra = tag.extra
  if key == "scope" or key == "container" then
    tag[key] = value
  elseif key == "extends" then
    tag.inherits = value
  elseif key == "type" or key == "return" then
    tag.typeref = value
  elseif key == "provider" then
    extra.provider = value
  elseif key == "syntax" then
    tag.declaration = value
  elseif key == "subcommand" then
    local name, description = value:match("^(%S+)%s+(.+)$")
    assert(name and #name <= 128, "Expected a subcommand and description")
    extra.subcommands = extra.subcommands or {}
    extra.subcommands[name] = { description = description }
    tag.current_command = extra.subcommands[name]
  elseif key == "option" then
    extra = tag.current_command or extra
    local flag, description = value:match("^(%S+)%s+(.+)$")
    assert(flag and #flag <= 128, "Expected an option spelling and description")
    extra.options = extra.options or {}
    extra.options[flag] = description
  elseif key == "static" then
    extra.static = true
  elseif key == "requires" then
    local module, statement = value:match("^(%S+)%s+(.+)$")
    assert(module and statement, "Incomplete import")
    extra.requires = { module = module, statement = statement }
  elseif key == "alternative" then
    append(extra.requires, "alternatives", value)
  elseif key == "example" then
    append(extra, "examples", value)
  elseif key == "value" then
    local spelling, description = value:match("^(%S+)%s+#%s+(.+)$")
    append(extra, "values", spelling or value)
    if description then
      extra.value_docs = extra.value_docs or {}
      extra.value_docs[spelling] = description
    end
  elseif key == "param" or key == "kwarg" then
    local label, default = value:match("^(.-) = (.*)$")
    label = label or value
    local name, typeref = label:match("^(.-): (.+)$")
    assert(name and name ~= "", "Incomplete parameter")
    if default == "..." then default = "" end
    append(extra, key == "param" and "parameters" or "keywords", {
      name = name:gsub("^%.%.%.", ""),
      typeref = typeref,
      default = default,
      label = key == "param" and label or nil,
    })
  else
    error("Unknown interface annotation @" .. key)
  end
end

---Formats without declaration syntax use one LuaDoc-style block per symbol.
---Preserve Markdown literally and finish each record at the next blank line.
---@param lines string[]
---@param checkpoint? function
local function annotations(lines, checkpoint)
  local tags, tag, docs = {}, nil, {}
  ---Flush the pending interface record and its documentation.
  local function finish()
    if not tag then return end
    if #docs > 0 then tag.documentation = table.concat(docs, "\n") end
    if tag.extra.parameters and not tag.signature then
      local labels = {}
      for i, p in ipairs(tag.extra.parameters) do
        local default = p.default == "" and "..." or p.default
        labels[i] = p.label .. (default and " = " .. default or "")
      end
      tag.signature = "(" .. table.concat(labels, ", ") .. ")"
    end
    tag.current_command = nil
    tags[#tags + 1] = tag
    tag, docs = nil, {}
  end
  for n, raw in ipairs(lines) do
    if n % 256 == 0 and checkpoint and not checkpoint() then
      error("cancelled")
    end
    local line = raw:gsub("[\r\n]+$", "")
    local key, value = line:match("^%-%-%-@([%w_]+)%s*(.*)$")
    if line == "" then
      finish()
    elseif key and not tag then
      local name, args = value:match("^([^%(]+)(%(.*)$")
      if key ~= "function" and key ~= "method" then
        name, args = nil, nil
      end
      name = name or value
      assert(name ~= "", "Missing declaration at line " .. n)
      tag = {
        name = name,
        kind = key,
        signature = args,
        line = n,
        col = #key + 6,
        extra = {},
      }
    elseif key then
      attribute(tag, key, value)
    else
      docs[#docs + 1] =
        assert(line:match("^%-%-%- ?(.*)"), "Invalid comment at line " .. n)
    end
  end
  finish()
  return tags, {}, {}, {}
end

---Choose the package's interface reader and return the declarations it emits.
---@param language string
---@param path string
---@param lines string[]
---@param checkpoint? function
---@param origin? table|string
function Interfaces.scan(language, path, lines, checkpoint, origin)
  if path:match("%.api$") then return annotations(lines, checkpoint) end
  local _, syntax = Interfaces.annotated(path, language, origin)
  if syntax then
    return require("plugins.slp.scanners.interface").scan(
      syntax,
      path,
      lines,
      checkpoint
    )
  end
  return Scanner.scan(language, lines, nil, checkpoint, { interface = true })
end

return Interfaces
