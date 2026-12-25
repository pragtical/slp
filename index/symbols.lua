---Combine indexed files and live edits for definition, completion and search
---queries.

local Languages = require "plugins.slp.protocol.languages"
local Access = require "plugins.slp.analysis.access"
local Construction = require "plugins.slp.analysis.construction"
local core = require "core"
local Imports = require "plugins.slp.analysis.imports"
local Documentation = require "plugins.slp.protocol.documentation"
local Commands = require "plugins.slp.completion.commands"
local Locals = require "plugins.slp.analysis.locals"
local Groups = require "plugins.slp.analysis.groups"
local PathIndex = require "plugins.slp.completion.pathindex"

---@class slp.values
---@field [integer] string
---@field examples? string[]
---@field descriptions? table<string,string> Markdown help by insertion text

---@class slp.tag
---@field indexed? boolean Whether the member uses an indexed access spelling
---@field annotated? boolean Loaded from an annotation-based library
---@field segment? boolean Intermediate namespace component
---@field declared? boolean
---@field depth? integer
---@field outline_scope? string
---@field params? table
---@field ["public"]? boolean
---@field default_name? string
---@field export_scope? string
---@field name string
---@field outline? table|false Display spelling and position, or false for another name on the same row
---@field write? boolean Live assignment that can reuse an earlier lexical binding
---@field branch? table Conditional arm containing a live variable assignment
---@field path string|core.doc Absolute path, or the document for an untitled buffer
---@field line integer
---@field col? integer
---@field body_line? integer First line of a live loop binding's body
---@field body_col? integer Byte column of the body opener
---@field last? integer
---@field stop? integer
---@field receiver? string
---@field implicit? boolean
---@field operator? string
---@field static? boolean Class member flag supplied by the library catalog
---@field parameters? table[]
---@field keywords? table[] Named arguments offered at the call site
---@field subcommands? table<string,table> Command groups with descriptions and options
---@field options? table<string,string> Command options with Markdown help
---@field kind string
---@field constructible? boolean Library declaration permits explicit construction
---@field scope? string
---@field scope_kind? string
---@field language? string
---@field signature? string
---@field declaration? string
---@field typeref? string
---@field type_name? string Qualified annotation for this class
---@field extra? table Additional data from the language package
---@field access? string
---@field inherits? string
---@field roles? string
---@field library? string
---@field external? boolean Parsed from installed source
---@field interface? string Library-relative source path including the library name
---@field provider? string Display name of the library or runtime that supplies the symbol
---@field category? string
---@field documentation? string
---@field examples? string[]
---@field values? slp.values
---@field alias? string
---@field container? string
---@field user? boolean
---@field exported? boolean
---@field module_type? boolean
---@field default_export? boolean
---@field export_as? string Comma-separated public spellings
---@field requires? table

---@class slp.file
---@field id? integer Database row hidden when a live buffer takes precedence
---@field reader? slp.reader
---@field library? string
---@field interface? string
---@field annotated? boolean
---@field user? boolean
---@field blocks? table
---@field namespaces? slp.tag[]
---@field source? string
---@field project? table
---@field export_aliases? table
---@field path string|core.doc
---@field change_id? integer
---@field imports? table[]
---@field tags slp.tag[]
---@field commands? table<string,table[]> Project command spellings by executable
---@field references slp.tag[]
---@field languages table<string,boolean>
---@field contributions? table<string,table<string,slp.tag>> Live group names by kind
---@field buffer? boolean
---@field ["private"]? table Index for a document-only embedded language
---@field parts? table<string,slp.file> Separate language views in the document outline
---@field base? string Language containing the surrounding document
---@field sorted? boolean
---@field locals? slp.tag[]
---@field variable_writes? table<string,slp.tag[]> File-level assignments for sigiled receivers
---@field language? string
---@field import_name? string Public spelling of a library interface
---@field external? boolean Installed source resolved outside the project
---@field import_aliases? string[] Alternate spellings in an including package
---@field export_scope? string Table returned by this module
---@field default_export? string Name of an explicit default export

---@class slp.index
---@field files table<string|core.doc,slp.file> Visible records by path or untitled document
---@field readers table Lazy SQLite readers for the attached roots
---@field live? table Mutable overlay retained while readers are attached
---@field names table
---@field prefixes table
---@field members table
---@field derived table
---@field bases table
---@field modules table
---@field interface_modules table
---@field interface_aliases table
---@field external_modules table
---@field module_files table Paths for module completion
---@field headers table Independent paths for include operands
---@field types table
---@field namespaces table
---@field count integer
---@field package_modules? table
local Index = {}
Index.__index = Index

---Create an empty index with independent symbol, module and header
---inventories.
---@return slp.index
function Index.new()
  return setmetatable({
    files = {},
    names = {},
    prefixes = {},
    members = {},
    derived = {},
    bases = {},
    modules = {},
    interface_modules = {},
    interface_aliases = {},
    external_modules = {},
    headers = PathIndex.new(),
    module_files = PathIndex.new(),
    types = {},
    namespaces = {},
    count = 0,
    readers = {},
  }, Index)
end

---Keep the mutable overlay independent of SQL results. Exact lookups use
---the same set interface as built-in libraries and merge all project roots.
---@param left table
---@param right table
local function merge(left, right)
  if not right or not next(right) then return left end
  if not left then return right end
  local result = {}
  for tag in pairs(left) do
    result[tag] = true
  end
  for tag in pairs(right) do
    result[tag] = true
  end
  return result
end

---Attach a project reader and combine its lazy lookups with live declarations.
---@param key string
---@param reader slp.reader
function Index:attach(key, reader)
  self.readers[key] = reader
  if self.live then return end
  self.live = { prefixes = self.prefixes, files = {} }
  for path, file in pairs(self.files) do
    self.live.files[path] = file
  end
  for _, field in ipairs {
    "names",
    "members",
    "types",
    "namespaces",
    "bases",
    "derived",
  } do
    local entries = self[field]
    self.live[field] = entries
    self[field] = setmetatable({}, {
      ---Read and cache a bucket on first use.
      ---@param name string
      __index = function(_, name)
        if not name then return end
        local result = entries[name]
        for _, source in pairs(self.readers) do
          result = merge(result, source:bucket(field, name))
        end
        return result
      end,
    })
  end
end

---Check whether the index contains namespace declarations.
function Index:has_namespaces()
  if next((self.live or self).namespaces) then return true end
  for _, reader in pairs(self.readers) do
    if reader:has("roots", "") then return true end
  end
end

---Select the two-byte bucket for case-insensitive name lookup.
---@param name string
local function prefix(name) return name:sub(1, 2):lower() end

local short_type, bases = Languages.short_type, Languages.bases
Index.short_type = short_type

---Add or remove one membership and discard empty buckets.
---@param map table
---@param key string|table
---@param item table|string
---@param add? boolean
local function link(map, key, item, add)
  if not key then return end
  local set = map[key] or {}
  set[item] = add or nil
  map[key] = (add or next(set)) and set or nil
end

---A spelling is a completion candidate as long as it has a definition or
---a member. Keep scopes out of the definition index used by navigation.
---@param name string
function Index:has_completion(name)
  local live = self.live or self
  if live.names[name] or live.members[name] then return true end
  for _, reader in pairs(self.readers or {}) do
    if reader:has("names", name) or reader:has("members", name) then
      return true
    end
  end
  return false
end

---Update the exact and prefix lookup tables for a symbol name.
---@param index slp.index
---@param map table
---@param name string
---@param tag? slp.tag
---@param add? boolean
local function link_name(index, map, name, tag, add)
  if not name then return end
  local previous = map[name]
  link(map, name, tag, add)
  if previous ~= map[name] then
    link(index.prefixes, prefix(name), name, Index.has_completion(index, name))
  end
end

---Update the lookup tables affected by one live declaration.
---@param index slp.index
---@param tag slp.tag
---@param add? boolean
---@param file slp.file
local function index_tag(index, tag, add, file)
  -- Structural rows such as array positions have no project identifier.
  if tag.indexed then return end
  link_name(index, index.names, tag.name, tag, add)
  if tag.kind == "namespace" then
    link(
      index.namespaces,
      tag.scope and tag.scope .. "." .. tag.name or tag.name,
      tag,
      add
    )
  end
  if tag.type_name then link(index.types, tag.type_name, tag, add) end
  if tag.scope then
    link_name(
      index,
      index.members,
      short_type(tag.scope, tag.language),
      tag,
      add
    )
  end
  if tag.inherits then
    link(index.bases, tag.name, tag, add)
    for base in bases(tag.inherits) do
      local name = short_type(base, tag.language)
      link(index.derived, name, tag, add)
      for _, ref in ipairs(file.imports or {}) do
        if ref.line > tag.line then break end
        if ref.alias == name and ref.name then
          link(index.derived, ref.name, tag, add)
        end
      end
    end
  end
end

---Search the public spelling, which can differ from the runtime binding.
---@param text string
---@param offer function
function Index:annotation_names(text, offer)
  for name, entries in pairs((self.live or self).types) do
    if name:sub(1, #text) == text then offer(name, next(entries)) end
  end
  for _, reader in pairs(self.readers) do
    reader:annotation_names(text, offer)
  end
end

---Find a declared annotation type for the given spelling.
---@param text string
function Index:annotated_type(text)
  local matches = self.types[text]
  if not matches then return end
  local tag = next(matches)
  if tag and not next(matches, tag) then
    if not tag.last and Languages.type_family(tag) then
      -- An alias of an incomplete type does not own its members.
      return tag.name,
        nil,
        tag.scope and tag.scope .. "." .. tag.name or tag.name
    end
    return tag.name, { [tag.path] = true }, tag.container
  end
end

---Resolve imports against indexed paths only. Keep a basename bucket so
---adding or closing one file never requires walking the rest of the project.
---@param index slp.index
---@param path string|core.doc
---@param file slp.file
---@param add? boolean
local function link_module(index, path, file, add)
  if type(path) ~= "string" or file.library and not file.interface then
    return
  end
  if file.annotated then
    -- A generated interface is a navigation target only. It must not
    -- introduce a module binding or change where project symbols resolve.
    if file.import_name then
      link(index.interface_modules, file.import_name, path, add)
      for _, alias in ipairs(file.import_aliases or {}) do
        link(index.interface_aliases, alias, path, add)
      end
    end
    return
  end
  if file.external and file.import_name then
    link(index.external_modules, file.import_name, path, add)
    for _, alias in ipairs(file.import_aliases or {}) do
      link(index.external_modules, alias, path, add)
    end
  end
  local stem = path:gsub("\\", "/"):gsub("%.[^./]+$", "")
  local name = stem:match("[^/]+$")
  link(index.modules, name, path, add)
  if Languages.directory_module(file.language, name) then
    link(index.modules, stem:match("([^/]+)/[^/]+$"), path, add)
  end
end

---Publish filenames with the existing project batches. Literal paths keep
---their physical base even when the same package also imports named modules.
---@param file slp.file
local function module_source(file)
  if not file or file.library or file.external then return end
  local operands = Languages.rules_for(file.language).file_paths
  if not operands then return end
  for _, spec in ipairs(operands) do
    if spec.modules then return true end
  end
end

---A library can split a module between a primary file and additional
---declarations in subdirectories. Prefer the primary file on a direct jump.
---@param spec string
function Index:interface_paths(spec)
  local paths, best = {}, math.huge
  local candidates = self.interface_modules[spec]
    or self.interface_aliases[spec]
  for path in pairs(candidates or {}) do
    local file = self.files[path]
    local _, depth = file.interface:gsub("/", "")
    if depth < best then
      best, paths = depth, {}
    end
    if depth == best then paths[path] = true end
  end
  return paths
end

---Order declarations by their position in source.
---@param a slp.tag
---@param b slp.tag
local function by_source(a, b)
  if a.line ~= b.line then return a.line < b.line end
  return a.name < b.name
end

---Scanners usually emit in source order, with a few out-of-order names
---on the same line. Bound the insertion work for less ordered inputs.
---@param tags slp.tag[]
function Index.order_tags(tags)
  local remaining = #tags
  for i = 2, #tags do
    local tag, j = tags[i], i
    while j > 1 and by_source(tag, tags[j - 1]) do
      tags[j] = tags[j - 1]
      j = j - 1
    end
    if j < i then
      tags[j] = tag
      remaining = remaining - (i - j)
      if remaining <= 0 then return table.sort(tags, by_source) end
    end
  end
end

---Incremental edits share their imports and untouched declarations. Only
---those tags are safe to keep linked, since an import can change a base.
---@param old? slp.file
---@param file? slp.file
function Index.changed_range(old, file)
  if
    not old
    or not old.buffer
    or not file
    or not file.buffer
    or not old.imports
    or old.imports ~= file.imports
    or old.tags == file.tags
  then
    return
  end
  local first, tail = 1, 0
  local before, after = old.tags, file.tags
  local common = math.min(#before, #after)
  while first <= common and before[first] == after[first] do
    first = first + 1
  end
  while
    tail <= common - first
    and before[#before - tail] == after[#after - tail]
  do
    tail = tail + 1
  end
  return first, tail
end

---A set per spelling keeps overloads and homonyms separate.
---@param path string|core.doc
---@param file slp.file? Omit to remove the previous file
---@param checkpoint? function
function Index:replace(path, file, checkpoint)
  local old = self.files[path]
  local first, tail = Index.changed_range(old, file)
  if not first then
    first, tail = 1, 0
  end
  if self.forward_cache then
    -- Adding or removing a module can change any suffix match. Editing
    -- a package entry can also change the prefix used by other files.
    if
      not old
      or not file
      or old.language ~= file.language
      or Imports.package_entry(path, file)
    then
      self.forward_cache = nil
    else
      self.forward_cache.edges[path] = nil
    end
  end
  PathIndex.replace_header(self, path, file)
  if type(path) == "string" then
    PathIndex.replace(self.module_files, path, file, module_source(file))
  end
  if old then
    link_module(self, path, old, false)
    if old.reader then
      old.reader:expose(old, false)
      self.count = self.count - old.count
    else
      for i = first, #old.tags - tail do
        index_tag(self.live or self, old.tags[i], false, old)
      end
      self.count = self.count - #old.tags
    end
  end
  self.files[path] = nil
  if self.live then self.live.files[path] = nil end
  if not file then return end
  link_module(self, path, file, true)
  if file.reader then
    self.files[path] = file
    file.reader:expose(file, true)
    self.count = self.count + file.count
    return
  end

  -- Library records and container trees are already in source order. The
  -- order carries the parent relationships for compact, single-line data.
  if not file.library and not file.sorted then
    if file.tags[1] and not file.tags[1].depth then
      Index.order_tags(file.tags)
    end
    file.sorted = true
  end
  file.default_export, file.export_scope, file.export_aliases = nil, nil, nil
  file.namespaces = {}
  file.contributions = nil
  for i, tag in ipairs(file.tags) do
    if i >= first and i <= #file.tags - tail then
      index_tag(self.live or self, tag, true, file)
    end
    if tag.extra and tag.extra.occurrences then
      file.contributions = file.contributions or {}
      local kind = file.contributions[tag.kind] or {}
      kind[tag.name] = tag
      file.contributions[tag.kind] = kind
    end
    if tag.exported and tag.scope then file.export_scope = tag.scope end
    if tag.module_type then file.export_scope = tag.name end
    if tag.kind == "namespace" then
      file.namespaces[#file.namespaces + 1] = tag
    end
    if tag.default_export then file.default_export = tag.name end
    if tag.export_as then
      file.export_aliases = file.export_aliases or {}
      for alias in tag.export_as:gmatch("[^,]+") do
        file.export_aliases[alias] = tag.name
      end
    end
    if checkpoint and i % 1024 == 0 then checkpoint() end
  end
  self.files[path] = file
  if self.live then self.live.files[path] = file end
  self.count = self.count + #file.tags
end

---Format a source location for display in a suggestion.
---@param tag slp.tag
function Index.location(tag)
  if tag.interface then
    local provider = tag.provider
      or (tag.user and "User library" or "Built-ins")
    return provider .. " · " .. tag.interface .. ":" .. tag.line
  end
  if tag.library then return tag.provider or tag.library end
  local path = tag.path
  if type(path) == "string" then
    path = core.normalize_to_project_dir(path)
  else
    path = path:get_name()
  end
  return path .. ":" .. tag.line
end

---Present the command usage or the qualified symbol name and signature.
---@param tag slp.tag
---@param query? slp.query
---@return string
function Index.label(tag, query)
  local usage = Commands.usage(tag, query)
  if usage then return usage end
  return Access.qualified(tag, query) .. (tag.signature or "")
end

---Determine whether using this declaration requires another import.
---@param tag slp.tag
---@param query? slp.query
function Index.missing_import(tag, query)
  if not tag.requires then return false end
  local modules = query and query.included or {}
  if modules[tag.requires.module] then return false end
  for _, alt in ipairs(tag.requires.alternatives or {}) do
    if modules[alt] then return false end
  end
  return true
end

---Present a callable's result separately from its source location.
---@param tag slp.tag
---@return string?
function Index.result_type(tag)
  if not tag.signature or not tag.typeref then return end
  return Access.type_name(tag.language, tag.typeref:gsub("^unknown:", ""))
end

---Format a parameter as a lexical binding, including any required sigil.
---@param tag slp.tag
---@param param table
---@return string
function Index.parameter_name(tag, param)
  return Access.qualified {
    kind = "parameter",
    language = tag.language,
    name = param.name,
  }
end

---Format the symbol's signature or declaration for the current query.
---@param tag slp.tag
---@param type_shown? boolean
local function symbol_detail(tag, type_shown)
  local spec = Languages.rules_for(tag.language).commands
  local kind = spec and Commands.applicable(spec, tag) and "command" or tag.kind
  local text = (tag.language or "") .. " " .. kind
  if tag.category then text = text .. " · " .. tag.category end
  if tag.access then text = text .. " · " .. tag.access end
  if tag.roles then text = text .. " · " .. tag.roles end
  if tag.extra and tag.extra.condition then
    text = text .. " · " .. tag.extra.condition
  end
  if tag.typeref and not type_shown then
    local typeref = tag.typeref:gsub("^unknown:", "")
    text = text .. " · " .. Access.type_name(tag.language, typeref)
  end
  if tag.inherits then
    local bases = tag.inherits:gsub(
      "[^,]+",
      function(name) return Access.type_name(tag.language, name) end
    )
    text = text .. " · inherits " .. bases
  end
  return text
end

---Describe the statement required to import a library declaration.
---@param tag slp.tag
---@param query? slp.query
local function import_label(tag, query)
  return Index.missing_import(tag, query) and "requires" or "included via"
end

---Combine type, visibility, owner and source information for display.
---@param tag slp.tag
---@param query? slp.query
---@param type_shown? boolean
---@return string
function Index.detail(tag, query, type_shown)
  local text = symbol_detail(tag, type_shown)
  if tag.requires then
    text = text
      .. " · "
      .. import_label(tag, query)
      .. " "
      .. tag.requires.statement
  end
  return text .. " · " .. Index.location(tag)
end

---Build the Markdown documentation shared by completion and symbol tabs.
---@param tag slp.tag
---@param query? slp.query
---@return string
function Index.description(tag, query)
  local language = tag.language or query and query.language
  local separator = query
    and Construction.separator(query.construction, query.language)
  local qualified
  if separator and tag.scope then
    local qualify = query.construction.qualify
    qualified = qualify and qualify(tag.name, tag, query)
      or tag.scope:gsub("%.", separator) .. separator .. tag.name
  end
  local parts = {
    Documentation.code(
      language,
      qualified
        or Commands.usage(tag, query)
        or tag.declaration
        or Index.label(tag, query)
    ),
  }
  local prose, returns, documented_type =
    Documentation.sections(tag.documentation)
  local result = documented_type or Index.result_type(tag)
  if
    result
    and not returns
    and not (tag.declaration and tag.declaration:find(result, 1, true))
  then
    parts[#parts + 1] = "**Returns**\n\n"
      .. Documentation.code(language, result)
  end
  local summary, details
  if tag.examples and tag.declaration and prose then
    -- Keep a short example visible above long lists of alternative forms.
    summary, details = prose:match("^([^\n]+)\n\n(.+)$")
  end
  if prose then parts[#parts + 1] = Documentation.markdown(summary or prose) end
  if tag.examples then
    parts[#parts + 1] =
      Documentation.code(language, table.concat(tag.examples, "\n"))
  end
  if details then parts[#parts + 1] = Documentation.markdown(details) end
  local params = {}
  for _, param in ipairs(tag.parameters or {}) do
    local text = param.documentation
    if text and text ~= "" then
      params[#params + 1] = "- `"
        .. Index.parameter_name(tag, param)
        .. "`  "
        .. text
    end
  end
  if #params > 0 then
    parts[#parts + 1] = Documentation.markdown(table.concat(params, "\n"))
  end
  if returns then
    local heading = result and "**Returns** `" .. result .. "` — "
      or "**Returns** "
    parts[#parts + 1] = Documentation.markdown(heading .. returns)
  end

  local detail = symbol_detail(tag, result ~= nil)
    .. " · "
    .. Index.location(tag)
  if tag.declaration and tag.scope and not qualified then
    local _, scope = Access.qualified(tag, query)
    if scope then detail = scope .. " · " .. detail end
  end
  if tag.requires then detail = detail .. " · " .. import_label(tag, query) end
  parts[#parts + 1] = Documentation.markdown(detail)
  if tag.requires then
    parts[#parts + 1] = Documentation.code(language, tag.requires.statement)
  end
  return table.concat(parts, "\n\n")
end

---Check whether the current file can use this candidate.
---@param file? slp.file
---@param tag slp.tag
local function relevant(file, tag)
  if not file or not next(file.languages) then return true end
  if file.languages[tag.language] then return true end
  local compatible = Languages.rules_for(tag.language).compatible
  if compatible then
    for _, other in ipairs(compatible) do
      if file.languages[other] then return true end
    end
  end
  return false
end

---Rank a declaration using scope, import and source proximity.
---@param tag slp.tag
---@param path? string|core.doc
---@param file? slp.file
---@param qualifier? string
---@param query? slp.query
local function score(tag, path, file, qualifier, query)
  local value = 0
  if tag.user then value = value + 12 end
  if tag.external and query and query.preferred[tag.path] then
    value = value + 8
  end
  -- A name contributed by the host is useful until a declaration exists.
  if tag.extra and tag.extra.contributed then value = value - 40 end
  if tag.interface then value = value + (tag.provider and 3 or 4) end
  if tag.requires then
    value = value + (Index.missing_import(tag, query) and -15 or 20)
  end
  if tag.library and tag.signature then value = value + 4 end
  if tag.library and tag.documentation then value = value + 2 end
  if tag.library and not qualifier and not tag.scope then value = value + 5 end
  if tag.library and tag.library ~= "Built-ins" then value = value + 1 end
  if relevant(file, tag) then value = value + 100 end
  if
    qualifier
    and tag.scope
    and (tag.scope == qualifier or tag.scope:match("([^%.:/]+)$") == qualifier)
  then
    value = value + 50
  end
  if tag.path == path then value = value + 25 end
  if query then
    if query.preferred[tag.path] then
      value = value + (query.preferred[tag.path] == 2 and 12 or 20)
    end
    if not qualifier and query.scope and tag.scope == query.scope then
      value = value + 30
    end
    if not qualifier and tag.scope then
      if query.namespace == tag.scope then
        value = value + 35
      elseif query.opened and query.opened[tag.scope] then
        value = value + 28
      end
    end
    if tag.path == path and tag.line <= query.line then value = value + 3 end
  end
  if not qualifier and tag.scope then value = value - 5 end
  if tag.kind == "constructor" and not qualifier then value = value - 40 end
  if tag.signature then value = value + 2 end
  if tag.kind == "prototype" or tag.kind == "declaration" then
    value = value - 10
  end
  return value
end

---Order candidates by rank with stable tie breaking.
---@param a table
---@param b table
local function before(a, b)
  if a.path ~= b.path then return tostring(a.path) < tostring(b.path) end
  if a.line ~= b.line then return a.line < b.line end
  return a.name < b.name
end

local canonical = Imports.canonical
local qualified_name = Imports.qualified_name

local nominal = {
  class = true,
  struct = true,
  union = true,
  interface = true,
  type = true,
  trait = true,
  namespace = true,
  enum = true,
  record = true,
  module = true,
  object = true,
  protocol = true,
}

---Resolve aliases before looking up a short name. Keep the qualified name
---even for an empty class so another class cannot supply its members.
---@param text string
---@param imports? table
---@param namespace? string
---@param opened? table
---@param qualify? function
function Index:resolve_type(text, imports, namespace, opened, qualify)
  local name = short_type(text)
  if not name then return end
  local raw = text:gsub("%b<>", ""):match("([%w_.:\\]+)[%s%*&?!]*$") or name
  local full = canonical(raw)
  local root, tail = full:match("^([%w_]+)(.*)$")
  local absolute = raw:find("^\\") or raw:find("^::")
  local binding = not absolute and imports and imports[root]
  local target
  if binding then
    if tail == "" then
      name = binding.name or binding.module or name
      if next(binding.paths) then target = binding.paths end
    end
    if binding.qualified and not binding.qualified:find("/") then
      full = binding.qualified .. tail
      if
        tail == ""
        and binding.name
        and binding.name ~= full:match("([%w_]+)$")
      then
        full = full .. "." .. binding.name
      end
    end
  end
  if qualify then
    local exact = qualify(raw, full, namespace, binding)
    if exact then return short_type(exact), exact, target end
  end
  ---Check declared and inferred namespace owners.
  ---@param key string
  local function exists(key)
    if self.namespaces[key] then return true end
    for tag in pairs(self.names[name] or {}) do
      if nominal[tag.kind] and qualified_name(tag) == key then return true end
    end
    for tag in pairs(self.members[name] or {}) do
      if canonical(tag.scope) == key then return true end
    end
  end
  local qualified
  if namespace and not binding and not absolute then
    local candidate = namespace .. "." .. full:gsub("^namespace%.", "")
    if exists(candidate) then qualified = candidate end
  end
  if
    not qualified
    and (absolute or full ~= name or binding)
    and exists(full)
  then
    qualified = full
  end
  if not qualified and not binding and not absolute then
    for scope in pairs(opened or {}) do
      local candidate = scope .. "." .. full
      if exists(candidate) then
        if qualified then return name end -- ambiguous wildcard imports
        qualified = candidate
      end
    end
  end
  if not qualified and exists(name) then qualified = name end
  return name, qualified, target
end

---Several independent modules can define the same type. Restrict members
---only when two actual bodies compete, so a lone forward declaration or
---an out-of-line implementation cannot hide members.
---@param name string
---@param full? string
---@param path string|core.doc
---@param preferred? table
function Index:type_paths(name, full, path, preferred)
  local declarations = self.names[name]
  local first = declarations and next(declarations)
  if not first or not next(declarations, first) then return end
  local count, selected, best = 0, nil, math.huge
  for tag in pairs(declarations) do
    if
      nominal[tag.kind]
      and tag.last
      and (not full or qualified_name(tag) == full)
    then
      count = count + 1
      local rank = tag.path == path and 0 or preferred and preferred[tag.path]
      if rank then
        if rank < best then
          selected, best = {}, rank
        end
        if rank == best then selected[tag.path] = true end
      end
    end
  end
  if count > 1 then return selected end
end

---Inheritance is relative to the file that declares the child, even when
---navigation started in a file with different aliases and wildcard imports.
---@param tag slp.tag
---@param base string
---@param library? slp.index
function Index:base_scope(tag, base, library)
  local annotated, target, scope = self:annotated_type(base)
  if annotated then return annotated, scope, target, self end
  local file = self.files[tag.path]
  local imports, _, _, opened =
    Imports.collect(self, file, tag.line, {}, tag.col)
  local qualify = Languages.rules_for(tag.language).qualify
  local name, full, paths =
    self:resolve_type(base, imports, tag.scope, opened, qualify)
  if paths then
    local path = next(paths)
    local module = self.files[path]
    if module and module.export_scope and not next(paths, path) then
      return short_type(module.export_scope, tag.language),
        module.export_scope,
        paths,
        self
    end
  end
  if
    library
    and not paths
    and (not full or qualify)
    and not self:has_members(name)
  then
    local libname, libscope =
      library:resolve_type(base, imports, tag.scope, opened, qualify)
    if library:has_members(libname) then
      return libname, libscope, nil, library
    end
  end
  return name, full, paths, self
end

---Only build the caller's ancestry when a lookup actually encounters
---protected members. The queried type can be unrelated to the caller.
---@param query? slp.query
---@param scope? string
function Index:can_access_protected(query, scope)
  if not query or not query.scope then return false end
  if not query.ancestors then
    local names, queue = { [query.scope] = true }, { query.scope }
    for _, current in ipairs(queue) do
      for tag in pairs(self.bases[short_type(current, query.language)] or {}) do
        if qualified_name(tag) == current then
          for base in bases(tag.inherits) do
            local name, full = self:base_scope(tag, base, query.library)
            local key = full or name
            if key and not names[key] and #queue < 128 then
              names[key] = true
              queue[#queue + 1] = key
            end
          end
        end
      end
    end
    query.ancestors = names
  end
  return query.ancestors[scope]
end

---Apply visibility restrictions for the requesting scope.
---@param tag slp.tag
---@param path? string|core.doc
---@param query? slp.query
local function accessible(tag, path, query)
  if query and query.variable_only ~= nil then
    if query.variable_only ~= Access.variable_kind(tag.kind) then
      return false
    end
    if query.variable_only and not tag.library then
      if tag.path ~= path or tag.line > query.line then return false end
      if
        query.owner
        and Languages.rules_for(query.language).sigil_variables.local_only
      then
        return false
      end
    end
  end
  if tag.access == "local" then return tag.path == path end
  if tag.access and tag.language then
    local file_access = Languages.rules_for(tag.language).file_access
    if file_access and file_access[tag.access] then return tag.path == path end
  end
  if tag.access == "private" and query then return query.scope == tag.scope end
  return true
end

---Collect and rank the visible tags from an exact-name bucket.
---@param entries table
---@param path? string|core.doc
---@param file? slp.file
---@param qualifier? string
---@param query? slp.query
---@param binding? slp.binding
local function sorted_tags(entries, path, file, qualifier, query, binding)
  local results, scores = {}, {}
  for tag in pairs(entries or {}) do
    if
      accessible(tag, path, query)
      and (qualifier or not query or not query.allow_bare or query.allow_bare(
        tag,
        query,
        binding
      ))
      and (not query or not query.phrase or tag.kind == query.phrase)
    then
      results[#results + 1] = tag
      scores[tag] = score(tag, path, file, qualifier, query)
    end
  end
  table.sort(results, function(a, b)
    if scores[a] ~= scores[b] then return scores[a] > scores[b] end
    return before(a, b)
  end)
  return results
end

---Return matching declarations in lookup order.
---@param name string
---@param path? string|core.doc
---@param qualifier? string
---@param query? slp.query
---@param binding? slp.binding
function Index:lookup(name, path, qualifier, query, binding)
  return sorted_tags(
    self.names[name],
    path,
    self.files[path],
    qualifier,
    query,
    binding
  )
end

---A module can export a callable directly. Match its entire import path
---before treating a local alias as a catalog symbol.
---@param binding? slp.binding
---@param query? slp.query
function Index:imported(binding, query)
  if
    not binding
    or binding.name
    or next(binding.paths)
    or not binding.module
  then
    return
  end
  local matches
  for tag in pairs(self.names[binding.module] or {}) do
    if
      tag.requires
      and tag.requires.module == binding.qualified
      and qualified_name(tag) == binding.qualified
    then
      matches = matches or {}
      matches[tag] = true
    end
  end
  if matches then return sorted_tags(matches, nil, nil, nil, query, binding) end
end

---Keep the ranked declaration's scope and type family. A header can expose
---only a forward declaration while the body lives outside its import tree.
---@param matches slp.tag[]
---@param all? slp.tag[]
local function prefer_bodies(matches, all)
  local first = matches[1]
  if not first or #matches == 1 and (first.last or not all) then
    return matches
  end
  -- Constructors share the type's name in some languages. An unqualified
  -- type lookup should still jump to the type, including in installed SDKs.
  if nominal[first.kind] and #matches > 1 then
    local targets = {}
    for _, tag in ipairs(matches) do
      if tag.kind ~= "constructor" or tag.scope ~= qualified_name(first) then
        targets[#targets + 1] = tag
      end
    end
    matches = targets
  end
  local family = Languages.type_family(first)
  if not family then return matches end
  local bodies = {}
  ---Group related declarations and identify forward declarations.
  ---@param tags slp.tag[]
  local function collect(tags)
    local forward = false
    for _, tag in ipairs(tags) do
      if tag.scope == first.scope and Languages.type_family(tag) == family then
        if tag.last then
          bodies[#bodies + 1] = tag
        else
          forward = true
        end
      end
    end
    return forward
  end
  if not collect(matches) then return matches end
  if #bodies == 0 and all then collect(all) end
  return #bodies > 0 and bodies or { first }
end

---Keep explicit member queries scoped. Without an operator the caller can
---still use a qualifier as a ranking hint for a general symbol search.
---@param name string
---@param path string|core.doc
---@param qualifier? string
---@param query? slp.query
---@return slp.tag[]
function Index:definitions(name, path, qualifier, query)
  local declarator = query and query.declarator
  if declarator and declarator.name == name and declarator.path == path then
    return { declarator }
  end
  if query and query.invalid_access then return {} end
  if query and query.groups then
    local names = Groups.lookup(self, query, name, true)
    if names then
      return sorted_tags(names[name], path, self.files[path], nil, query)
    end
  end
  if query and query.type_reference then
    return sorted_tags(
      self.types[query.type_reference],
      path,
      self.files[path],
      nil,
      query
    )
  end
  local binding = query and not qualifier and query.imports[name]
  if binding and binding.name then name = binding.name end
  if self:has_members(qualifier, query) then
    local members = self:member_names(qualifier, path, query, name)[name]
    return prefer_bodies(
      sorted_tags(members, path, self.files[path], qualifier, query)
    )
  end
  if qualifier and query and query.operator then return {} end
  local at_caret = query
    and query.line
    and path
    and not qualifier
    and not binding
    and not query.target
  if at_caret and query.variables and query.variables[name] then
    return Locals.reaching(query.variables[name], query.line, query.col)
  end
  local results = self:lookup(name, path, qualifier, query, binding)
  if query and query.phrase and #results > 1 then
    local declarations = {}
    for _, tag in ipairs(results) do
      if not (tag.extra and tag.extra.contributed) then
        declarations[#declarations + 1] = tag
      end
    end
    if #declarations > 0 then results = declarations end
  end
  local file = self.files[path]
  if file and results[1] and relevant(file, results[1]) then
    while #results > 0 and not relevant(file, results[#results]) do
      results[#results] = nil
    end
  end
  if query and not qualifier then
    local first = results[1]
    if
      at_caret
      and first
      and first.kind == "variable"
      and first.col
      and first.path == path
    then
      local writes = {}
      for _, tag in ipairs(results) do
        if
          tag.kind == "variable"
          and tag.path == path
          and tag.scope == first.scope
        then
          writes[#writes + 1] = tag
        end
      end
      return Locals.reaching(writes, query.line, query.col or math.huge)
    end
    local scoped, imported, nearby = {}, {}, {}
    for _, tag in ipairs(results) do
      if
        (not query.target or query.target[tag.path])
        and (
          binding and binding.qualified == qualified_name(tag)
          or query.qualified and qualified_name(tag) == query.qualified
          or not query.qualified and query.scope and tag.scope == query.scope
        )
      then
        scoped[#scoped + 1] = tag
      end
      if
        tag.scope
        and (
          tag.scope == query.namespace
          or query.opened and query.opened[tag.scope]
        )
      then
        nearby[#nearby + 1] = tag
      end
      if
        (query.target or binding and binding.paths or query.preferred)[tag.path]
      then
        imported[#imported + 1] = tag
      end
    end
    if #scoped > 0 then return prefer_bodies(scoped, results) end
    if not binding and not query.target and #nearby > 0 then
      return prefer_bodies(nearby, results)
    end
    if
      #imported > 0 and (query.target or binding or results[1].path ~= path)
    then
      return prefer_bodies(imported, results)
    end
  end
  return prefer_bodies(results)
end

---Infer a binding's type using local declarations, project symbols and
---libraries.
---@param name string
---@param path string|core.doc
---@param library? slp.index
---@param local_tag? slp.tag
---@param query? slp.query
function Index:type_of(name, path, library, local_tag, query)
  if local_tag then
    local typename = short_type(local_tag.typeref, local_tag.language)
    if
      typename
      and (
        self:has_completion(typename)
        or (library and library:has_completion(typename))
      )
    then
      return typename
    end
    return
  end
  for _, tag in ipairs(self:definitions(name, path, nil, query)) do
    local typename = short_type(tag.typeref, tag.language)
    if
      typename
      and (
        self:has_completion(typename) or (library and library.members[typename])
      )
    then
      return typename
    end
  end
end

---Collect indexed references with the requested spelling.
---@param name string
---@return slp.tag[]
function Index:references(name)
  local results = {}
  for _, file in pairs((self.live or self).files) do
    for _, tag in ipairs(file.references or {}) do
      if tag.name == name then results[#results + 1] = tag end
    end
  end
  for _, reader in pairs(self.readers) do
    reader:references(name, results)
  end
  table.sort(results, before)
  return results
end

---Test whether a scope has members visible to the current query.
---@param scope? string
---@param query? slp.query
function Index:has_members(scope, query)
  if not scope then return end
  if query and query.members then return true end
  if query and query.module then
    return self.files[next(query.module)] ~= nil
  end
  if query and query.namespace_path then return true end
  if query and query.alternatives then
    for _, other in ipairs(query.alternatives) do
      if self:has_members(other.name) then return true end
    end
  end
  local live = self.live or self
  if live.members[scope] or live.bases[scope] then return true end
  for _, reader in pairs(self.readers) do
    if reader:has("members", scope) or reader:has("bases", scope) then
      return true
    end
  end
  for tag in pairs(self.names[scope] or {}) do
    if nominal[tag.kind] then return true end
  end
end

---Breadth first so overrides hide more distant definitions without losing
---overloads at the same depth. Limit work on cycles and generated hierarchies.
---@param qualifier? string
---@param path string|core.doc
---@param query? slp.query
---@param only? string
---@param partial? string
function Index:member_names(qualifier, path, query, only, partial)
  local names, depths, file = {}, {}, self.files[path]
  local hidden
  ---Preserve overloads at the nearest visible inheritance depth.
  ---@param tag slp.tag
  ---@param depth integer
  ---@param alias? string
  local function offer(tag, depth, alias)
    local name = alias or tag.name
    if (only and name ~= only) or not relevant(file, tag) then return end
    if partial and name:sub(1, #partial):lower() ~= partial then return end
    -- An explicit implementation can be called only through its contract.
    -- Hide both the body and the inherited declaration on this receiver.
    local contract = tag.extra and tag.extra.declaration_scope
    if contract then
      hidden = hidden or {}
      hidden[contract] = hidden[contract] or {}
      hidden[contract][name] = true
      return
    end
    if hidden and hidden[tag.scope] and hidden[tag.scope][name] then return end
    if
      tag.access == "private"
      and (depth > 0 or not query or query.scope ~= tag.scope)
    then
      return
    end
    if
      tag.access == "protected"
      and not self:can_access_protected(query, tag.scope)
    then
      return
    end
    if
      tag.access
      and tag.access ~= "local"
      and not accessible(tag, path, query)
    then
      return
    end
    if
      not Access.accepts(tag, query, depth)
      or not Construction.accepts(tag, query)
    then
      return
    end
    if not depths[name] or depth < depths[name] then
      names[name], depths[name] = {}, depth
    end
    if depth == depths[name] then
      names[name][tag] = depth
      return true
    end
  end
  if query and query.members then
    for _, tag in ipairs(query.members) do
      offer(tag, 0)
    end
    if query.structural then return names end
  end
  ---Visit live and saved members belonging to this scope.
  ---@param source slp.index
  ---@param scope? string
  ---@param visit function
  local function members(source, scope, visit)
    if not scope then return end
    local live = source.live or source
    local entries = only and live.names[only] or live.members[scope]
    for tag in pairs(entries or {}) do
      if not only or short_type(tag.scope, tag.language) == scope then
        visit(tag)
      end
    end
    for _, reader in pairs(source.readers) do
      reader:members(nil, scope, partial, only, visit)
    end
  end
  if query and query.namespace_path then
    local scope = query.namespace_path
    if scope == "" then
      local live = self.live or self
      local kinds = query.root_kinds
      ---Check whether the declaration is a root of the imported module.
      ---@param tag slp.tag
      local function root(tag)
        if
          not tag.scope
          and kinds[tag.kind]
          and tag.access ~= "local"
          and not tag.indexed
        then
          return offer(tag, 0)
        end
      end
      if kinds then
        for _, source in pairs(live.files) do
          for _, tag in ipairs(source.tags) do
            root(tag)
          end
        end
      end
      for name, entries in pairs(live.namespaces) do
        if not name:find(".", 1, true) then offer(next(entries), 0) end
      end
      local wanted = {}
      for kind, enabled in pairs(kinds or {}) do
        if
          enabled
          and (
            not query.construction
            or Construction.is_type(query.construction, { kind = kind })
          )
        then
          wanted[#wanted + 1] = kind
        end
      end
      for _, reader in pairs(self.readers) do
        if #wanted > 0 then
          reader:members(nil, nil, partial, only, root, wanted, query.automatic)
        end
        reader:namespace_children(
          nil,
          only or partial or "",
          function(_, _, tag) offer(tag, 0) end
        )
      end
    else
      members(self, short_type(scope, query.language), function(tag)
        if canonical(tag.scope) == scope then return offer(tag, 0) end
      end)
    end
    return names
  end
  if query and query.module then
    for target in pairs(query.module) do
      local source = self.files[target]
      local scope = source and source.export_scope
      if scope and self.bases[short_type(scope, query.language)] then
        local methods =
          self:member_names(short_type(scope, query.language), path, {
            qualified = scope,
            target = { [target] = true },
            library = query.library,
          }, only, partial)
        for _, candidates in pairs(methods) do
          for method, depth in pairs(candidates) do
            offer(method, depth)
          end
        end
      end
      ---Include public aliases of the exported declaration.
      ---@param tag slp.tag
      local function exported(tag)
        local found
        if tag.export_as then
          for alias in tag.export_as:gmatch("[^,]+") do
            found = offer(tag, 0, alias) or found
          end
        end
        local visible = tag.exported
        if visible == nil then
          if not tag.scope then
            visible = tag.access ~= "private" and tag.access ~= "local"
          else
            visible = tag.scope_kind == "module"
              or tag.scope_kind == "namespace"
              or tag.scope_kind == "unknown"
          end
        end
        return visible and offer(tag, 0) or found
      end
      if source and source.reader then
        source.reader:members(source, nil, partial, only, exported)
      else
        for _, tag in ipairs(source and source.tags or {}) do
          exported(tag)
        end
      end
    end
    return names
  end
  local queue, seen = {}, {}
  ---Schedule another base scope for breadth-first lookup.
  ---@param name string
  ---@param qualified? string
  ---@param depth integer
  ---@param target? table
  ---@param source? table
  local function enqueue(name, qualified, depth, target, source)
    local key = qualified or name
    if not key or seen[key] or #queue >= 128 then return end
    seen[key] = true
    queue[#queue + 1] = {
      name = name,
      qualified = qualified,
      depth = depth,
      target = target,
      source = source or self,
    }
  end
  enqueue(qualifier, query and query.qualified, 0, query and query.target)
  if query and query.alternatives then
    for _, other in ipairs(query.alternatives) do
      enqueue(other.name, other.qualified, 0, path and other.target)
    end
  end
  local i = 1
  while i <= #queue do
    local scope, depth, qualified =
      queue[i].name, queue[i].depth, queue[i].qualified
    local preferred, source = queue[i].target, queue[i].source
    members(source, scope, function(tag)
      if
        (not preferred or preferred[tag.path])
        and (not qualified or canonical(tag.scope) == qualified)
      then
        return offer(tag, depth)
      end
    end)
    for tag in pairs(source.bases[scope] or {}) do
      if
        relevant(file, tag)
        and (not preferred or preferred[tag.path])
        and (not qualified or qualified_name(tag) == qualified)
      then
        for base in bases(tag.inherits) do
          local name, full, paths, provider =
            source:base_scope(tag, base, query and query.library)
          if name then enqueue(name, full, depth + 1, paths, provider) end
        end
      end
    end
    i = i + 1
  end
  return names
end

---Find matching bodies without discarding alternative implementations.
---@param name string
---@param path string|core.doc
---@param query? slp.query
function Index:implementations(name, path, query)
  local root, full, paths = self:resolve_type(
    name,
    query and query.imports,
    query and query.namespace,
    query and query.opened
  )
  if not root then return {} end
  local queue = { { name = root, full = full, paths = paths } }
  local results, seen = {}, { [full or root] = true }
  local i = 1
  while i <= #queue do
    local parent = queue[i]
    for tag in pairs(self.derived[parent.name] or {}) do
      local key = qualified_name(tag)
      if not seen[key] and relevant(self.files[path], tag) then
        for base in bases(tag.inherits) do
          local base_name, qualified, targets = self:base_scope(tag, base)
          if
            base_name == parent.name
            and (not parent.full or not qualified or parent.full == qualified)
            and (not parent.paths or not targets or parent.paths[next(targets)])
          then
            seen[key] = true
            results[#results + 1] = tag
            queue[#queue + 1] =
              { name = tag.name, full = key, paths = { [tag.path] = true } }
            break
          end
        end
      end
    end
    i = i + 1
  end
  table.sort(results, before)
  return results
end

---Scope fields can also contain headings, file paths or internal names
---generated by SLP for anonymous structures.
---@param scope string
local function named_scope(scope)
  return not scope:find("[%s/]") and not scope:match("__anon%x+$")
end

---Bare namespace names must be reachable from the caller. Apply the
---same check to a parent inferred from one of its members, otherwise a
---rejected namespace reappears as soon as it contains a declaration.
---@param tag slp.tag
---@param inferred? boolean
---@param query slp.query
---@param binding? slp.binding|false
function Index.visible_namespace(tag, inferred, query, binding)
  local rules = Languages.rules_for(query.language)
  local policy = rules.namespace_completion
  if not policy and not rules.qualify then return true end
  local full = inferred and canonical(tag.scope) or qualified_name(tag)
  local scope, name = full:match("^(.*)%.([^.]+)$")
  name = name or full
  if query.import_context then return not scope end
  if rules.qualify then
    local target = rules.qualify(
      name,
      binding and binding.qualified or name,
      query.namespace,
      binding
    )
    return not target or target == full
  end
  if binding then return not binding.name or binding.qualified == full end
  if policy.allow and policy.allow(full, query) then return true end
  if not scope then return policy.root end
  if policy.opened and query.opened and query.opened[scope] then return true end
  local current = query.namespace
  if not current then return false end
  if current == scope then return policy.current or policy.enclosing end
  return policy.enclosing and current:sub(1, #scope + 1) == scope .. "."
end

---Choose a candidate for this name after applying receiver and binding
---constraints.
---@param entries table
---@param path string|core.doc
---@param file? slp.file
---@param qualifier? string
---@param infer_scope? boolean
---@param query? slp.query
---@param binding? slp.binding|false
local function best_match(
  entries,
  path,
  file,
  qualifier,
  infer_scope,
  query,
  binding
)
  if not entries then return end
  local best, rank, alternatives
  for tag, depth in pairs(entries) do
    local kind = infer_scope and tag.scope_kind or tag.kind
    if
      relevant(file, tag)
      and accessible(tag, path, query)
      and (infer_scope or qualifier or not query or not query.allow_bare or query.allow_bare(
        tag,
        query,
        binding
      ))
      and (qualifier or tag.kind ~= "constructor")
      and not (tag.extra and tag.extra.declaration_scope)
      and tag.kind ~= "destructor"
      and (not infer_scope or named_scope(tag.scope))
      and (qualifier or not query or kind ~= "namespace" or Index.visible_namespace(
        tag,
        infer_scope,
        query,
        binding
      ))
      and Construction.accepts(tag, query)
      and (not query or not query.phrase or tag.kind == query.phrase)
      and not (query and query.context_only and query.context_only[tag.kind])
      and (not tag.library or not tag.scope or qualifier or binding or infer_scope or tag.kind ~= "method")
      and (not binding or not next(binding.paths) or binding.paths[tag.path])
    then
      -- member_names already filtered overrides. Score all viable receiver
      -- types equally, including alternatives after a conditional. Use depth
      -- to break ties without crowding inherited methods out of the popup.
      local member = type(depth) == "number"
      local value =
        score(tag, path, file, member and tag.scope or qualifier, query)
      if member then value = value - math.min(depth, 8) / 10 end
      if binding then value = value + 40 end
      if
        best
        and best.scope ~= tag.scope
        and query
        and query.construction
        and query.construction.qualify
        and not binding
        and not qualifier
      then
        -- Keep both choices when a short spelling would select a different
        -- class. Repeated declarations of the same namespace share a row.
        alternatives = alternatives or {}
        for _, candidate in ipairs { best, tag } do
          local spelling = Construction.insert(candidate.name, candidate, query)
          alternatives[spelling] = candidate
        end
      end
      local prefer = not best
        or value > rank
        or (value == rank and before(tag, best))
      if
        best
        and query
        and query.construction
        and best.scope == tag.scope
        and (best.kind == "namespace") ~= (tag.kind == "namespace")
      then
        -- Both have the same insertion text. Show the class documentation.
        -- Typing a path separator still resolves the namespace.
        prefer = best.kind == "namespace"
      end
      if prefer then
        best, rank = tag, value
      end
    end
  end
  return best, rank, alternatives
end

---Classify a declaration for use as the owner of a qualified lookup.
---@param tag slp.tag
function Index.scope_kind(tag)
  return tag.scope_kind ~= "unknown" and tag.scope_kind or "scope"
end

---Limit sorting and allocation for common prefixes with thousands of hits.
---The exact spelling must survive even when the popup is limited to one row.
---@param name string
---@param rank integer
---@param other table
local function ahead(name, rank, other)
  if rank ~= other.rank then return rank > other.rank end
  if #name ~= #other.name then return #name < #other.name end
  return name < other.name
end

---Retain the strongest completion for one spelling and its declaration
---alternatives.
---@param matches table
---@param name string
---@param tag slp.tag
---@param rank integer
---@param inferred boolean
local function keep_completion(matches, name, tag, rank, inferred)
  if matches[100] and not ahead(name, rank, matches[100]) then return end
  local lo, hi = 1, #matches + 1
  while lo < hi do
    local mid = math.floor((lo + hi) / 2)
    if ahead(name, rank, matches[mid]) then
      hi = mid
    else
      lo = mid + 1
    end
  end
  table.insert(
    matches,
    lo,
    { name = name, tag = tag, rank = rank, inferred = inferred }
  )
  matches[101] = nil
end

---Combine local and indexed completion candidates for the prefix at the caret.
---@param partial string Prefix without the receiver
---@param path? string|core.doc
---@param qualifier? string
---@param query? slp.query
---@return table<string,table> items Keyed by insertion text
---@return boolean? grouped Whether the query used a group lookup
function Index:complete(partial, path, qualifier, query)
  if query and query.invalid_access then return {} end
  local file = self.files[path]
  local needle = partial:lower()
  local construction = query and query.construction
  local groups = query and query.groups and Groups.lookup(self, query, partial)
  local scoped = self:has_members(qualifier, query)
  if qualifier and query and query.operator and not scoped then return {} end
  local names
  if groups then
    names = groups
  elseif scoped then
    names = self:member_names(qualifier, path, query, nil, needle)
  elseif #needle >= 2 then
    names = self.prefixes[prefix(needle)] or {}
  else
    -- Start short queries with local definitions, then sample other files.
    names = {}
    local count = 0
    ---Consider only names matching the current prefix and lookup.
    ---@param name string
    local function consider(name)
      if
        name
        and not names[name]
        and name:sub(1, #needle):lower() == needle
      then
        names[name] = true
        count = count + 1
      end
    end
    ---Collect definitions from one eligible source file.
    ---@param source slp.file
    local function add_candidates(source)
      for _, tag in ipairs(source.tags) do
        if
          not tag.indexed
          and relevant(file, tag)
          and accessible(tag, path, query)
          and Construction.accepts(tag, query)
          and (not query or not query.phrase or tag.kind == query.phrase)
        then
          consider(tag.name)
          if not qualifier and not construction and tag.scope then
            consider(short_type(tag.scope, tag.language))
          end
          if count >= 250 then return end
        end
      end
    end
    if file and not file.reader then add_candidates(file) end
    for target in pairs(query and query.preferred or {}) do
      if self.files[target] and not self.files[target].reader then
        add_candidates(self.files[target])
      end
    end
    for _, source in pairs((self.live or self).files) do
      if count >= 250 then break end
      if source ~= file then add_candidates(source) end
    end
    -- The exact name can live outside the short-prefix sample.
    if partial ~= "" and self:has_completion(partial) then
      names[partial] = true
    end
  end
  local disk_names, disk_members, disk_only
  if not groups and not scoped and self.live then
    local namespace = query and query.namespace
    if namespace and not construction then
      local rules = Languages.rules_for(query.language)
      local policy = rules.namespace_completion
      if
        not (rules.qualify or policy and (policy.current or policy.enclosing))
      then
        namespace = nil
      end
    end
    disk_names, disk_members, disk_only = {}, {}, {}
    ---Separate saved matches by lookup column before ranking.
    ---@param column string
    ---@param name string
    ---@param tag slp.tag
    local function offer(column, name, tag)
      if not names[name] then disk_only[name] = true end
      link(column == "name" and disk_names or disk_members, name, tag, true)
    end
    for _, reader in pairs(self.readers) do
      local preferred = {}
      for target in pairs(query and query.preferred or {}) do
        local source = self.files[target]
        if source and source.reader == reader then
          preferred[#preferred + 1] = source.id
        end
      end
      reader:complete(
        partial,
        preferred,
        offer,
        query and query.phrase,
        construction and construction.kinds,
        namespace,
        query and query.automatic,
        query and query.variable_only == false
      )
      if
        construction and Construction.separator(construction, query.language)
      then
        reader:namespace_children(query.namespace, partial, offer)
      end
    end
  end
  local matches = {}
  ---Merge candidates with this spelling into the completion list.
  ---@param name string
  local function consider(name)
    if
      name:sub(1, #needle):lower() == needle
      and (query and query.phrase or needle:find("%s") or not name:find("%s"))
      and (groups or not name:match("^%d+$"))
    then
      local binding = not groups
        and not qualifier
        and query
        and query.imports[name]
      local target = binding and binding.name or name
      -- Completing a common name can otherwise load every occurrence on
      -- the last keystroke. The prefix query already includes exact hits
      -- and runs separate passes for imports and the current namespace.
      local batched = disk_names
        and not binding
        and (name ~= partial or query and query.automatic)
      local entries
      if groups or scoped then
        entries = names[name]
      elseif batched then
        entries = merge(self.live.names[target], disk_names[target])
      else
        entries = self.names[target]
      end
      local best, rank, alternatives =
        best_match(entries, path, file, qualifier, false, query, binding)
      -- Only the importing document owns this alias and its jump location.
      -- The library pass shares the bindings but has no source document.
      if
        file
        and not best
        and not construction
        and binding
        and not binding.name
        and next(binding.paths)
      then
        best = {
          name = name,
          kind = "module",
          line = binding.line,
          path = path,
          language = file.language,
          category = "Imported module",
        }
        rank = 140
      end
      if not best and binding then
        best, rank =
          best_match(self.names[name], path, file, qualifier, false, query)
      end
      -- Some parsers emit only the members of a module or type. Use a
      -- matching member as evidence only when no relevant definition exists.
      local inferred = not best
        and not qualifier
        and not groups
        and not construction
      if inferred then
        local members
        if batched then
          members = merge(self.live.members[target], disk_members[target])
        else
          members = self.members[target]
        end
        best, rank = best_match(members, path, file, nil, true, query, binding)
      end
      if
        best and (not query or not query.phrase or best.kind == query.phrase)
      then
        -- Prefer a nearly complete name over a longer sibling. Keep the
        -- adjustment smaller than the boost for an explicitly imported file.
        if scoped or #partial > 0 then
          rank = rank - math.min(12, #name - #partial)
        end
        if name:sub(1, #partial) == partial then rank = rank + 6 end
        if query and query.priority then rank = rank + query.priority(best) end
        local exact = name == partial
        if alternatives then
          name = Construction.insert(name, best, query)
          for spelling, alternative in pairs(alternatives) do
            if spelling ~= name then
              keep_completion(
                matches,
                spelling,
                alternative,
                exact and math.huge or rank - 1,
                false
              )
            end
          end
        end
        keep_completion(
          matches,
          name,
          best,
          exact and math.huge or rank,
          inferred
        )
      end
    end
  end
  for name in pairs(names) do
    consider(name)
  end
  if disk_only then
    for name in pairs(disk_only) do
      consider(name)
    end
  end
  if query and not qualifier and not groups then
    for name in pairs(query.imports) do
      if not names[name] and not (disk_only and disk_only[name]) then
        consider(name)
      end
    end
  end
  local items = {}
  for _, match in ipairs(matches) do
    local tag = match.tag
    if match.inferred then
      tag = {
        name = match.name,
        kind = Index.scope_kind(tag),
        language = tag.language,
        path = tag.path,
        line = tag.line,
        library = tag.library,
        provider = tag.provider,
        category = "Inferred from member " .. tag.name,
      }
    end
    tag = Access.present(tag, query)
    local spelling = query and query.access and query.access.spelling
    local name = spelling and spelling(match.name, tag, query) or match.name
    items[name] = {
      tag = tag,
      inferred = match.inferred,
      rank = match.rank,
    }
    local item = items[name]
    if
      query
      and query.automatic
      and #matches > 24
      and name ~= partial
      and tag.has_params
    then
      -- Pragtical calls onhover for the selected suggestion. Avoid opening
      -- a parameter cursor per row when only one description is visible.
      ---Defer formatting until the user highlights this candidate.
      ---@param selected table
      item.onhover = function(_, selected)
        selected.desc = Index.description(tag, query)
      end
    else
      item.desc = Index.description(tag, query)
    end
  end
  return items, groups ~= nil
end

---Compare workspace search matches by relevance and stable source order.
---@param a table
---@param b table
local function better(a, b)
  if a.score ~= b.score then return a.score > b.score end
  if a.tag.name ~= b.tag.name then return a.tag.name < b.tag.name end
  return before(a.tag, b.tag)
end

---Keep a small ranked window for workspace queries. Broad matches can return
---tens of thousands of tags, and sorting all of them stalls the command bar.
---@param matches table
---@param tag slp.tag
---@param value number
local function offer(matches, tag, value)
  if #matches == 200 and value < matches[200].score then return end
  local item = { tag = tag, score = value }
  local lo, hi = 1, #matches + 1
  while lo < hi do
    local mid = math.floor((lo + hi) / 2)
    if better(item, matches[mid]) then
      hi = mid
    else
      lo = mid + 1
    end
  end
  if lo <= 200 then
    table.insert(matches, lo, item)
    matches[201] = nil
  end
end

---Search a supplied tag list or the workspace with cooperative cancellation.
---@param query string
---@param tags? slp.tag[]
---@param checkpoint? function
function Index:search(query, tags, checkpoint)
  local matches = {}
  if tags then
    for _, tag in ipairs(tags) do
      local value = query == "" and 0
        or system.fuzzy_match(Index.label(tag), query)
        or system.fuzzy_match(Index.detail(tag), query)
      if value then matches[#matches + 1] = { tag = tag, score = value } end
    end
    if query ~= "" then table.sort(matches, better) end
  else
    -- Keep iteration valid if a buffer closes while the query is suspended.
    local files = (self.live or self).files
    if checkpoint then
      local snapshot = {}
      for _, file in pairs(files) do
        snapshot[#snapshot + 1] = file
      end
      files = snapshot
    end
    for _, file in pairs(files) do
      for i, tag in ipairs(file.tags) do
        if not tag.indexed then
          local rank = query == "" and 0 or system.fuzzy_match(tag.name, query)
          if not rank and tag.scope then
            rank = system.fuzzy_match(Access.qualified(tag), query)
          end
          if rank then offer(matches, tag, rank) end
        end
        if query == "" and #matches == 200 then break end
        if checkpoint and i % 1024 == 0 and not checkpoint() then return {} end
      end
      if query == "" and #matches == 200 then break end
      if checkpoint and not checkpoint() then return {} end
    end
    for _, reader in pairs(self.readers) do
      local ok = reader:search(
        query,
        function(tag, value) offer(matches, tag, value) end,
        checkpoint
      )
      if not ok then return {} end
    end
  end
  local results = {}
  for i, item in ipairs(matches) do
    results[i] = {
      text = Index.label(item.tag),
      info = Index.detail(item.tag),
      tag = item.tag,
    }
  end
  return results
end

return Index
