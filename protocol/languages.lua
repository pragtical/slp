---The editor discovers packages once. Workers receive only the selected
---language's file matchers and the name of its bundled rule module.

local M = {}
local packages, names, extensions, filenames, patterns, headers =
  {}, {}, {}, {}, {}, {}
local libraries, hosts = {}, {}
local labels = {}
local generation = 0
local empty = {}

---Return the selected package settings or an empty table for an unknown
---language.
---@param language? string
function M.settings(language) return packages[language] or empty end

---Match literal tokens, including overlapping operators. The same table is
---used in the worker, the popup, call analysis and navigation.
---@param language string
---@param text string
---@param stop? integer
function M.accessor(language, text, stop)
  local p = packages[language]
  if not p then return end
  stop = stop or #text
  while stop > 0 and text:sub(stop, stop):find("%s") do
    stop = stop - 1
  end
  local best, namespace
  for _, op in ipairs(p.operators or empty) do
    if
      #op <= stop
      and (not best or #op > #best)
      and text:sub(stop - #op + 1, stop) == op
    then
      best = op
    end
  end
  for _, op in ipairs(p.namespace_operators or empty) do
    if
      #op <= stop
      and (not best or #op >= #best)
      and text:sub(stop - #op + 1, stop) == op
    then
      best, namespace = op, true
    end
  end
  if best then return stop - #best, best, namespace end
end

---A shared separator can qualify either a namespace or a member. Only
---distinguish the two when the package explicitly defines both sets.
---@param language string
---@param operator string
function M.access_role(language, operator)
  local p = packages[language]
  if not p or not p.namespace_operators or not next(p.namespace_operators) then
    return
  end
  local namespace, member
  for _, op in ipairs(p.namespace_operators) do
    if op == operator then namespace = true end
  end
  for _, op in ipairs(p.operators or empty) do
    if op == operator then member = true end
  end
  if namespace and not member then return "namespace" end
  if member and not namespace then return "member" end
end

---Forward counterpart for the scanner's lookahead after a closing call.
---@param language string
---@param text string
---@param start integer
function M.accessor_at(language, text, start)
  local p = M.settings(language)
  for _, ops in ipairs { p.operators or empty, p.namespace_operators or empty } do
    for _, op in ipairs(ops) do
      if text:sub(start, start + #op - 1) == op then return true end
    end
  end
end

---Check whether a token introduces a variable in this language.
---@param language string
---@param token string
function M.is_sigil(language, token)
  for _, sigil in ipairs(M.settings(language).sigils or empty) do
    if sigil == token then return true end
  end
  return false
end

---Load the selected rules on demand or return an empty set for an unsupported
---language.
---@param language? string
function M.rules_for(language)
  if M.has_rules(language) then return M.rules(language) end
  return empty
end

---A shared header can use a different visibility policy than a source
---file. Use the same classification when switching between the two.
---@param language string
---@param path? string
function M.file_role(language, path)
  if type(path) ~= "string" then return end
  local rules = M.rules_for(language)
  if not rules.source_extensions then return end
  local ext = path:match("%.([^.\\/]+)$")
  if not ext then return end
  if rules.source_extensions[ext] or rules.source_extensions[ext:lower()] then
    return "source"
  end
  if rules.header_extensions and rules.header_extensions[ext:lower()] then
    return "header"
  end
end

---SLP can qualify a type or a scope with a namespace. Keep the final
---component for matching a receiver at a call site.
---@param text string?
---@param language? string
---@return string? name Final identifier without its type decorations
function M.short_type(text, language)
  if not text then return end
  text = text:gsub("%b[]", "")
  if text:match("^[%w_\128-\255]+$") then return text end
  -- Match from the end. Trying every starting offset in a long qualified
  -- name makes minified JavaScript and deeply nested JSON expensive.
  local reversed = text:reverse()
  local first = text:find("<", 1, true)
  local last = first and reversed:find(">", 1, true)
  if last and first + last <= #text then
    reversed = reversed:sub(1, last - 1) .. text:sub(1, first - 1):reverse()
  end
  -- Use the same identifier alphabet as expression lookup. Keep the
  -- normal array, generic and pointer handling for decorated owners.
  local identifier = language and M.rules_for(language).receiver_identifier
  local pattern = identifier and "^[%s%*&%[%]?!]*(" .. identifier .. "+)"
    or "^[%s%*&%[%]?!]*([%w_\128-\255]+)"
  local name = reversed:match(pattern)
  return name and name:reverse()
end

---A comma inside a generic argument list does not separate base classes.
---@param text string
function M.bases(text)
  return text:gsub("%b<>", ""):gsub("%b[]", ""):gsub("%b()", ""):gmatch("[^,]+")
end

---Only opted-in kinds use a missing body range to denote a forward declaration.
---@param tag slp.tag
function M.type_family(tag)
  local families = tag
    and (not tag.library or tag.external)
    and M.rules_for(tag.language).forward_types
  return families and families[tag.kind]
end

---Check whether a filename also identifies its containing module.
---@param language string
---@param name string
function M.directory_module(language, name)
  local modules = M.rules_for(language).directory_modules
  return modules == true or modules and modules[name]
end

---Match the right side of an assignment against constructor patterns.
---@param language string
---@param rhs string
function M.constructor(language, rhs)
  for _, pattern in ipairs(M.rules_for(language).constructors or empty) do
    local name = rhs:match(pattern)
    if name then return name end
  end
end

---Test a filename or header against a list of detection patterns.
---@param text string
---@param matchers string[]
local function matches(text, matchers)
  for _, pattern in ipairs(matchers or {}) do
    if text:find(pattern) then return true end
  end
end

---Choose the strongest language match for the supplied text.
---@param text string
---@param matchers string[]
local function best(text, matchers)
  local length, result = 0, nil
  for _, entry in ipairs(matchers) do
    local first, last = text:find(entry.pattern)
    if first and last - first + 1 >= length then
      result, length = entry.language, last - first + 1
    end
  end
  return result
end

---Build detection and label tables from a validated catalog.
---@param catalog table
function M.configure(catalog)
  generation = generation + 1
  libraries, hosts, labels = {}, {}, {}
  packages, names, extensions, filenames, patterns, headers =
    {}, {}, {}, {}, {}, {}
  for _, entry in ipairs(catalog.entries) do
    local s, language = entry.spec, entry.spec.language
    local p = packages[language]
      or { extensions = {}, files = {}, filenames = {} }
    packages[language] = p
    if entry.rule then
      p.rule = entry.rule
      labels[entry.rule:lower()] = language
      p.embeds = s.embeds
      for _, target in ipairs(s.embeds or empty) do
        hosts[target] = hosts[target] or {}
        table.insert(hosts[target], language)
      end
      if entry.path then
        local folder = entry.path:gsub("\\", "/"):match("^(.*)/[^/]+$")
        if folder then libraries[folder .. "/libraries/"] = language end
      end
    end
    if s.preferred_extensions then p.preferred = s.preferred_extensions end
    if s.exclude_extensions then
      p.excluded = {}
      for _, ext in ipairs(s.exclude_extensions) do
        p.excluded[ext] = true
      end
    end
    for _, key in ipairs { "operators", "namespace_operators", "sigils" } do
      if s[key] then p[key] = s[key] end
    end
    names[language:lower()] = language
    for _, syntax in ipairs(s.syntaxes or {}) do
      names[syntax:lower()] = language
    end
    for _, ext in ipairs(s.extensions or {}) do
      ext = ext:gsub("^%.", ""):lower()
      extensions[ext], p.extensions[ext] = language, true
    end
    for _, file in ipairs(s.filenames or {}) do
      filenames[file], p.filenames[file] = language, true
    end
    for _, pattern in ipairs(s.files or {}) do
      p.files[#p.files + 1] = pattern
      local ext = pattern:match("^%%%.([%w]+)%$$")
      if ext then
        p.extensions[ext] = true
        extensions[ext] = language
      else
        patterns[#patterns + 1] = { pattern = pattern, language = language }
      end
    end
    for _, pattern in ipairs(s.headers or {}) do
      headers[#headers + 1] = { pattern = pattern, language = language }
    end
  end
  for language, p in pairs(packages) do
    for _, ext in ipairs(p.preferred or empty) do
      extensions[ext] = language
    end
  end
  for key, language in pairs(extensions) do
    if M.has_rules(language) then labels[key] = language end
  end
  for key, language in pairs(names) do
    if M.has_rules(language) then labels[key] = language end
  end
end

---Choose the document's language using its path, header and syntax metadata.
---@param doc core.doc
function M.detect(doc)
  if doc.slp_language then return doc.slp_language end
  local path = doc.abs_filename or doc.filename or ""
  local first = doc.lines and doc.lines[1]
  local previous = doc.slp_detection
  if
    previous
    and previous.path == path
    and previous.syntax == doc.syntax
    and previous.first == first
    and previous.version == generation
    and previous.ext == doc.suggested_extension
  then
    return previous.name
  end
  local syntax = doc.syntax and names[(doc.syntax.name or ""):lower()]
  path = path:gsub("\\", "/")
  local base = path:match("[^/]+$") or ""
  local ext = base:match("%.([^%.]+)$") or doc.suggested_extension or ""
  ext = ext:gsub("^%.", "")
  -- Interface extensions may overlap other languages or lack a syntax
  -- plugin. Only known library roots override normal file detection.
  local root = path:match("^(.*/libraries/)[^/]+/.+$")
  local library = root and libraries[root]
  if library and (path:match("%.api$") or M.matches(library, path)) then
    return library
  end
  local selected = filenames[base] or best("/" .. path, patterns)
  if syntax and M.matches(syntax, path) then selected = syntax end
  selected = selected
    or extensions[ext]
    or extensions[ext:lower()]
    or syntax
    or (first and best(first:sub(1, 512), headers))
  doc.slp_detection = {
    version = generation,
    name = selected,
    syntax = doc.syntax,
    path = doc.abs_filename or doc.filename or "",
    first = first,
    ext = doc.suggested_extension,
  }
  return selected
end

---Check whether a path belongs to the requested language.
---@param language string
---@param path string
function M.matches(language, path)
  local p = packages[language]
  if not p then return false end
  local file = path:gsub("\\", "/")
  local base = file:match("[^/]+$") or ""
  local ext = base:match("%.([^%.]+)$") or ""
  if p.excluded and p.excluded[ext] then return false end
  return p.filenames[base]
    or p.extensions[ext]
    or p.extensions[ext:lower()]
    or matches("/" .. file, p.files)
    or false
end

---Report whether this language has a scanner package.
---@param language string
function M.has_rules(language)
  return packages[language] and packages[language].rule ~= nil
end

---Some thread.create implementations omit empty tables in arguments.
---@param language string
local function package_spec(language)
  local spec = packages[language]
  local result = { rule = spec.rule }
  for _, field in ipairs {
    "extensions",
    "files",
    "filenames",
    "operators",
    "namespace_operators",
    "sigils",
    "excluded",
    "embeds",
  } do
    if spec[field] and next(spec[field]) then result[field] = spec[field] end
  end
  return result
end

---Only project-visible guests need reverse file matchers. A language
---named in a documentation fence never expands the project walk.
---@param language string
---@param path string
function M.host(language, path)
  if M.matches(language, path) then return language end
  for _, host in ipairs(hosts[language] or empty) do
    if M.matches(host, path) then return host end
  end
end

---Prepare the serializable language settings needed by an indexing job.
---@param language string
function M.package(language)
  local result = package_spec(language)
  local spec = M.rules_for(language).embeddings
  if spec and spec.labels then result.labels = labels end
  if hosts[language] then
    result.hosts = hosts[language]
    result.packages = {}
    for _, host in ipairs(result.hosts) do
      result.packages[host] = package_spec(host)
    end
  end
  return result
end

---Install the supplied package settings in a worker's Lua state.
---@param language string
---@param spec table
function M.worker(language, spec)
  if spec.labels then labels = spec.labels end
  hosts[language] = spec.hosts
  for host, package in pairs(spec.packages or empty) do
    package.extensions = package.extensions or {}
    package.filenames = package.filenames or {}
    packages[host] = package
  end
  spec.extensions, spec.filenames = spec.extensions or {}, spec.filenames or {}
  packages[language] = spec
end

---Require the selected package's rule module only when needed.
---@param language string
function M.rules(language)
  return require(
    "plugins.slp.languages." .. packages[language].rule .. ".rules"
  )
end

---A fence label can name a package, syntax or registered extension.
---@param label string
function M.resolve(label)
  if not label then return end
  return labels[label:lower()]
end

---Return the registered language names in display order.
function M.list()
  local result = {}
  for language in pairs(packages) do
    result[#result + 1] = language
  end
  table.sort(result)
  return result
end

return M
