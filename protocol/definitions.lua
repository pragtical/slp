---The same literal format is used by bundled and user-authored files.
---No definition file is imported as a Lua module or evaluated as a script.

local common = require "core.common"
local storage = require "core.storage"
local Storage = require "plugins.slp.index.storage"

local Definitions = {}
Definitions.__index = Definitions

-- Resolve the plugin link before matching a buffer to a bundled interface.
local source = debug.getinfo(1, "S").source:sub(2)
local directory_path = common.dirname(system.absolute_path(source) or source)
Definitions.root = common.dirname(directory_path)

local filename = "definitions.lua"

---Locate the language package directory below a plugin or profile root.
---@param root string
local function directory(root) return root .. PATHSEP .. "languages" end

---Reject empty names and control characters in a scalar field.
---@param value unknown
---@param field string
local function name(value, field)
  assert(
    type(value) == "string" and value:find("%S") and not value:find("%c"),
    "expected a nonempty string for " .. field
  )
end

---Require a dense sequence with positive integer keys.
---@param value unknown
---@param field string
local function list(value, field)
  assert(type(value) == "table", field .. " must be a list")
  for i in pairs(value) do
    assert(
      type(i) == "number" and i >= 1 and i <= #value and i % 1 == 0,
      field .. " must be a list"
    )
  end
  return value
end

---Validate a sequence of nonempty names.
---@param items table
---@param field string
local function names(items, field)
  for _, value in ipairs(list(items, field)) do
    name(value, field)
  end
end

---Check filename patterns before the editor uses them for detection.
---@param items table
---@param field string
local function patterns(items, field)
  for _, pattern in ipairs(list(items, field)) do
    assert(
      type(pattern) == "string" and pcall(string.find, "", pattern),
      "invalid file pattern"
    )
  end
end

---Validate word categories and their vocabulary.
---@param words table
local function vocabulary(words)
  assert(type(words) == "table", "words must be a table")
  for kind, items in pairs(words) do
    name(kind, "kind")
    if type(items) ~= "string" then names(items, "words") end
  end
end

local optional = {
  extensions = names,
  filenames = names,
  syntaxes = names,
  include = names,
  embeds = names,
  operators = names,
  namespace_operators = names,
  sigils = names,
  preferred_extensions = names,
  exclude_extensions = names,
  files = patterns,
  headers = patterns,
  words = vocabulary,
}

---Validate a language definition before registration or serialization.
---@param spec table
local function validate(spec)
  assert(
    type(spec) == "table" and spec.version == 1,
    "expected definitions version 1"
  )
  name(spec.language, "language")
  for key, value in pairs(spec) do
    if key ~= "version" and key ~= "language" then
      local check = optional[key]
      assert(check, "unknown definition field " .. tostring(key))
      check(value, key)
    end
  end
end

---Build a portable destination for an authored language definition.
---@param root string
---@param language string
function Definitions.path(root, language)
  return directory(root)
    .. PATHSEP
    .. Storage.language_key(language)
    .. PATHSEP
    .. filename
end

---Programmatic authoring API for generators. Write through a temporary file
---and keep the previous version intact when validation or publication fails.
---@param root string
---@param spec table
function Definitions.save(root, spec)
  local ok, err = pcall(validate, spec)
  if not ok then return nil, err end
  local path = Definitions.path(root, spec.language)
  local temp = require("core").temp_filename(".part", common.dirname(path))
  local saved, reason = storage.save(
    Storage.language_key(spec.language),
    common.basename(temp),
    spec,
    directory(root)
  )
  if saved then
    saved, reason = Storage.replace(temp, path)
  end
  if not saved then
    os.remove(temp)
    return nil, reason
  end
  return path
end

---Load bundled definitions and apply user packages to the same catalog.
---@param root? string
function Definitions.load(root)
  local catalog = setmetatable({ languages = {}, entries = {} }, Definitions)
  ---Collect package definitions from one installation root.
  ---@param dir string
  ---@param user boolean
  local function add(dir, user)
    dir = directory(dir)
    local files = system.list_dir(dir) or {}
    table.sort(files)
    for _, folder in ipairs(files) do
      local path = dir .. PATHSEP .. folder .. PATHSEP .. filename
      if system.get_file_info(path) then
        local spec, err = storage.load(folder, filename, dir)
        if not spec then
          return nil, err or "Invalid definition file " .. path
        end
        local ok, reason = pcall(validate, spec)
        if not ok then return nil, path .. " · " .. tostring(reason) end
        local language = spec.language
        local group = catalog.languages[language] or {}
        local entry = { spec = spec, user = user, path = path }
        if
          not user
          and folder:match("^[%w_]+$")
          and system.get_file_info(
            dir .. PATHSEP .. folder .. PATHSEP .. "rules.lua"
          )
        then
          entry.rule = folder
        end
        group[#group + 1] = entry
        catalog.languages[language] = group
        catalog.entries[#catalog.entries + 1] = entry
      end
    end
    return true
  end
  local ok, err = add(Definitions.root, false)
  if not ok then return nil, err end
  if root then
    ok, err = add(root, true)
    if not ok then return nil, err end
  end
  for _, entry in ipairs(catalog.entries) do
    for _, language in ipairs(entry.spec.embeds or {}) do
      if not catalog.languages[language] then
        return nil, "Unknown embedded language: " .. language
      end
    end
    for _, language in ipairs(entry.spec.include or {}) do
      if not catalog.languages[language] then
        return nil, "Unknown definitions: " .. language
      end
    end
  end
  return catalog
end

---Visit the declared words with their categories.
---@param spec table
---@param emit function
function Definitions.words(spec, emit)
  for kind, words in pairs(spec.words or {}) do
    if type(words) == "string" then
      for word in words:gmatch("%S+") do
        emit(word, kind)
      end
    else
      for _, word in ipairs(words) do
        emit(word, kind)
      end
    end
  end
end

---Emit the vocabulary registered for a single language.
---@param language string
---@param add function
function Definitions:visit(language, add)
  local seen = {}
  ---Offer the words assigned to one vocabulary category.
  ---@param key string
  local function visit(key)
    if seen[key] then return end
    seen[key] = true
    for _, entry in ipairs(self.languages[key] or {}) do
      for _, base in ipairs(entry.spec.include or {}) do
        visit(base)
      end
      add(entry)
    end
  end
  visit(language)
end

return Definitions
