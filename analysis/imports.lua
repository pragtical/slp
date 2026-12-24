---Bind imports and aliases to files and declarations visible at the caret.

local Languages = require "plugins.slp.protocol.languages"
local common = require "core.common"

local Imports = {}

---Normalize qualified separators to the dotted keys used by the index.
---@param text string
function Imports.canonical(text)
  return (text:gsub("[:\\]+", "."):gsub("^%.", ""))
end

---Join a declaration to its canonical owner, leaving global names unqualified.
---@param tag slp.tag
function Imports.qualified_name(tag)
  return tag.scope and Imports.canonical(tag.scope) .. "." .. tag.name
    or tag.name
end

---A namespace is lexical. Imported paths alone cannot distinguish classes
---declared in separate namespace blocks in the same physical file.
---@param file? slp.file
---@param line integer
---@param col? integer
function Imports.namespace(file, line, col)
  local current
  for _, tag in ipairs(file and (file.namespaces or file.tags) or {}) do
    if tag.line > line then break end
    if
      tag.kind == "namespace"
      and not tag.segment
      and (tag.line < line or tag.col <= (col or math.huge))
      and (
        not tag.last
        or tag.last > line
        or tag.last == line and tag.stop > (col or 1)
      )
    then
      current = tag.scope and tag.scope .. "." .. tag.name or tag.name
    end
  end
  return current
end

---Expand a grouped import and emit each binding through the supplied callback.
---@param list string
---@param add function
function Imports.group(list, add)
  local prefix, group = list:match("^(.-){(.*)}")
  for part in (group or list):gmatch("[^,]+") do
    local value = part:gsub("^%s*function%s+", ""):gsub("^%s*const%s+", "")
    local name = value:match("^%s*([%w_:\\%.]+)")
    if name then
      local leaf = name:match("([%w_]+)$")
      add((prefix or "") .. name, value:match("%s+as%s+([%w_]+)") or leaf, leaf)
    end
  end
end

---Strip the module spelling to infer its search root. Prefer the closest
---root containing the importer, keeping unrelated suffix matches tied.
---@param candidate? string
---@param tail string
---@param origin? string|false
local function suffix_rank(candidate, tail, origin)
  if not candidate or ("/" .. candidate):sub(-#tail) ~= tail then return 0 end
  local length = #candidate - #tail + 1 -- include the trailing separator
  if origin and origin:sub(1, length) == candidate:sub(1, length) then
    return 2 + length
  end
  return 1
end

---@class slp.binding
---@field name? string Original symbol for a named import
---@field module? string
---@field qualified string Full module or symbol name with canonical separators
---@field line integer
---@field paths table<string,boolean>

---Only named entry points can establish a package prefix for other files.
---@param path string|core.doc
---@param file slp.file
function Imports.package_entry(path, file)
  if type(path) ~= "string" or file.library or file.external then return end
  local entries = Languages.rules_for(file.language).directory_modules
  if type(entries) == "table" then
    local stem = common.basename(path):gsub("%.[^.]+$", "")
    return entries[stem]
  end
end

---A package can be checked out outside the namespace used at installation.
---Only infer a prefix for an enclosing package whose entry point imports
---through that prefix. Keep the remaining path relative to that exact root.
---@param index slp.index
---@param path string|core.doc
---@param suffix string Module components separated by slashes
---@return string? root Native directory of the enclosing package
---@return string? prefix Public name up to and including the package
function Imports.package_root(index, path, suffix)
  local file = index.files[path]
  if type(path) ~= "string" or not file or file.library or file.external then
    return
  end
  local entries = Languages.rules_for(file.language).directory_modules
  if type(entries) ~= "table" or suffix:find("^[/%.]") then return end
  local origin = PATHSEP .. path
  for start, name in suffix:gmatch("/()([^/]+)") do
    if origin:find(PATHSEP .. name .. PATHSEP, 1, true) then
      local prefix = suffix:sub(1, start + #name - 1)
      for target in pairs(index.modules[name] or {}) do
        local entry = index.files[target]
        local dir = common.dirname(target)
        if
          dir
          and entry.language == file.language
          and common.basename(dir) == name
          and common.path_belongs_to(path, dir)
          and Imports.package_entry(target, entry)
        then
          for _, ref in ipairs(entry.imports or {}) do
            local spec = ref.spec:gsub("::", "/"):gsub("[.\\]", "/")
            if spec:sub(1, #prefix + 1) == prefix .. "/" then
              return dir, prefix
            end
          end
        end
      end
    end
  end
end

---Match a module file either directly or through a named directory entry.
---@param target string
---@param file slp.file
---@param literal? boolean
local function module_names(target, file, literal)
  local full = target:gsub("\\", "/")
  -- Literal includes can be extensionless. A sibling named x.h is
  -- never evidence for an include of x, even in the same directory.
  if literal then return full, full end
  local bare = full:gsub("%.[^./]+$", "")
  local folder, name = bare:match("^(.*)/([^/]+)$")
  if not Languages.directory_module(file.language, name) then folder = nil end
  return full, bare, folder
end

---Import strings are hints about indexed files, never paths to read or run.
---Prefer an exact relative match, then a matching module suffix.
---@param index slp.index
---@param path string|core.doc
---@param spec string
---@param language? string
function Imports.resolve(index, path, spec, language)
  local paths, best = {}, 0
  local suffix = spec:gsub("\\", "/"):gsub("::", "/")
  local relative = suffix:match("^%.+/")
  local source = index.files[path]
  language = source and source.language or language
  local search = language and Languages.rules_for(language).import_search
  local literal = search and search.literal
  if type(literal) == "function" then literal = literal(spec) end
  if
    not literal
    and not suffix:find("/", 1, true)
    and not (language and Languages.matches(language, suffix))
  then
    suffix = suffix:gsub("^%.+", ""):gsub("%.", "/")
  end
  local dir = type(path) == "string" and common.dirname(path)
  local local_path
  if dir then
    local ok, normalized =
      pcall(common.normalize_path, dir .. PATHSEP .. suffix:gsub("/", PATHSEP))
    if ok then local_path = normalized:gsub("\\", "/") end
  end
  suffix = suffix:gsub("^%./", "")
  local stem = suffix:match("([^/]+)$")
  if not stem then return paths end
  stem = stem:gsub("%.[^.]+$", "")
  local tail = "/" .. suffix
  local origin = type(path) == "string" and path:gsub("\\", "/")
  for target in pairs(index.modules[stem] or {}) do
    local file = index.files[target]
    local full, bare, folder = module_names(target, file, literal)
    local rank = 0
    if
      local_path
      and (full == local_path or bare == local_path or folder == local_path)
    then
      rank = math.huge
    elseif literal and file.external then
      -- Another installed file may include a private sibling with the
      -- same spelling. Prefer the file directly under the search root.
      if file.interface == suffix then rank = 1 end
    elseif not relative then
      rank = math.max(
        suffix_rank(full, tail, origin),
        suffix_rank(bare, tail, origin),
        suffix_rank(folder, tail, origin)
      )
    end
    -- A bare import can match the importing file's own basename.
    if target == path and not relative and rank > 0 then rank = 1 end
    if rank > best then
      best, paths = rank, {}
    end
    if rank > 0 and rank == best then paths[target] = true end
  end
  if
    not next(paths)
    and not literal
    and not spec:find("^%.")
    and index.modules[stem]
  then
    local root, prefix = Imports.package_root(index, path, suffix)
    if root then
      local expected = root:gsub("\\", "/") .. suffix:sub(#prefix + 1)
      for target in pairs(index.modules[stem]) do
        local full, bare, folder = module_names(target, index.files[target])
        if full == expected or bare == expected or folder == expected then
          paths[target] = true
        end
      end
    end
  end
  -- A package can map an import to a differently named installed file.
  -- Preserve relative and suffix matches when both spellings are usable.
  if not next(paths) and index.package_modules then
    for target in pairs(index.package_modules[spec] or {}) do
      if index.files[target] then paths[target] = true end
    end
  end
  if not next(paths) and index.external_modules then
    for target in pairs(index.external_modules[spec] or {}) do
      paths[target] = true
    end
  end
  local rules = source and Languages.rules_for(source.language)
  if rules and rules.module_paths then
    return rules.module_paths(index, spec, paths)
  end
  return paths
end

---Rules select the grammar by first token. These helpers operate only on
---a single, bounded source line. The scanner owns the lexical range.
---@param boundary string
---@param keywords table
---@param fold? boolean
function Imports.root_context(boundary, keywords, fold)
  local last = "^.*" .. boundary .. "()"
  ---@param prefix string
  return function(prefix)
    local start = prefix:match(last) or 1
    local word = prefix:match("^%s*([%a_][%w_]*)%s", start)
    return word and keywords[fold and word:lower() or word]
  end
end

---Emit each named import with its local alias and source module.
---@param spec string
---@param list string
---@param add function
function Imports.named(spec, list, add)
  if not spec then return end
  for item in (list or ""):gmatch("[^,]+") do
    local original = item:match("^%s*([%w_$]+)")
    local alias = item:match("%s+as%s+([%w_$]+)")
    add(spec, alias or original, original)
  end
end

---Recognize literal module calls and optional assignments without evaluation.
---@param text string
---@param add function
function Imports.require_call(text, add)
  local assignment = text:gsub("^%s*[%a_]+%s+([%w_$]+%s*=)", "%1")
  local name, spec =
    assignment:match("^%s*([%w_$]+)%s*=%s*require%s*%(?%s*['\"]([^'\"]+)['\"]")
  if spec then
    add(spec, name)
    return
  end
  spec = text:match("^%s*require%s*%(?%s*['\"]([^'\"]+)")
  if spec then add(spec) end
end

---Packages supply anchored patterns with the import spelling in capture one.
---@param ... string
function Imports.literal(...)
  local patterns = { ... }
  ---@param text string
  ---@param add function
  return function(text, add)
    for _, pattern in ipairs(patterns) do
      local spec = text:match(pattern)
      if spec then
        add(spec)
        return
      end
    end
  end
end

---Extract a literal source path from a command or function call.
---@param text string
---@param add function
function Imports.source(text, add)
  local path = text:match("^%s*%w+%s*%(?%s*['\"]([^'\"]+)")
    or text:match("^%s*%w+%s+(%S+)")
  if path then add(path) end
end

---Turn a local source path into a module name without evaluating search
---paths or loading the module. Try compound suffixes before shorter ones.
---@param separator string
---@param ... string
function Imports.module_paths(separator, ...)
  local suffixes = { ... }
  ---@param paths table
  ---@param partial string
  ---@param quote string
  return function(paths, partial, quote)
    if partial:find("[:\\]") then return false end
    local join = partial:find("/", 1, true) and "/" or separator
    local pattern = join:gsub("(%W)", "%%%1")
    local prefix = partial:match("^.*" .. pattern) or ""
    paths.separator = join
    paths.prefix = prefix
    paths.directory = prefix:gsub(pattern, "/")
    paths.parents = join == "/"
    ---Convert a path component to a module segment without its file suffix.
    ---@param entry string
    ---@param directory? boolean
    paths.format = function(entry, directory)
      if entry:find(quote, 1, true) or entry:find("[:\\%c]") then return end
      local name
      if directory then
        name = entry:sub(1, -2)
      else
        for _, suffix in ipairs(suffixes) do
          if entry:sub(-#suffix) == suffix then
            name = entry:sub(1, -#suffix - 1)
            break
          end
        end
      end
      if not name or name == "" or name:find(separator, 1, true) then return end
      return name .. (directory and join or "")
    end
  end
end

---Record an opened namespace or an imported qualified name.
---@param text string
---@param add function
function Imports.using(text, add)
  local scope = text:match("^%s*using%s+namespace%s+([%w_:]+)")
    or text:match("^%s*using%s+([%w_.]+)%s*;")
  if scope then
    add(scope)
    return
  end
  local alias, target = text:match("^%s*using%s+([%w_]+)%s*=%s*([%w_.:]+)")
  if target then
    add(target, alias, target:match("([%w_]+)$"))
    return
  end
  Imports.parse(text, add)
end

---Extract the path from a quoted or angle-delimited directive.
---@param text string
---@param add function
function Imports.directive(text, add)
  local spec = text:match('^%s*#%s*%w+%s*[<"]([^>"]+)')
  if spec then add(spec) end
end

---The package supplies the delimiters. Leave an existing closing marker
---and anything following it alone, including comments on the same line.
---@param pattern string
---@param closers table
function Imports.header(pattern, closers)
  return {
    pattern = pattern,
    kind = "header",
    closers = closers,
    ---Close an unfinished include only when the rest of the line is empty.
    ---@param suffix string
    ---@param opener string
    accept = function(_, _, suffix, opener)
      local close = closers[opener:sub(-1)]
      if not close or not suffix:match("^%s*$") then return true end
      return true,
        {
          ---Keep the insertion point inside the closing delimiter.
          ---@param name string
          insert = function(name) return name .. close, #name end,
        }
    end,
  }
end

---Use the same byte range for an import and its unfinished spelling.
---@param contexts table
---@param forward? boolean
function Imports.from_headers(contexts, forward)
  ---@param text string
  ---@param add function
  return function(text, add)
    for _, context in ipairs(contexts) do
      if context.kind == "header" then
        local first, last = text:match(context.pattern)
        if
          first
          and last > first
          and (
            not context.closers
            or context.closers[text:sub(first - 1, first - 1)]
              == text:sub(last, last)
          )
        then
          add(text:sub(first, last - 1), nil, nil, nil, forward)
          return
        end
      end
    end
  end
end

---Dispatch the common import forms and emit any bindings they introduce.
---@param text string
---@param add function
function Imports.parse(text, add)
  local open = text:match("^%s*%w+%s+([%w_.]+)%.%*")
  if open then
    add(open)
    return
  end
  local name, spec = text:match("^%s*%w+%s*([%w_]*)%s*['\"]([^'\"]+)")
  if spec then
    name = name ~= "" and name
      or text:match("%s+as%s+([%w_]+)")
      or spec:match("([%w_]+)$")
    add(spec, name)
    return
  end
  local list = text:match("^%s*%w+%s+([^;#]+)")
  if not list then return end
  for item in list:gmatch("[^,]+") do
    spec = item:match("^%s*([%w_.:\\/]+)")
    if spec then
      local leaf = spec:match("([%w_]+)$")
      local local_name = item:match("%s+as%s+([%w_]+)")
      local named = spec:find("[\\:]") or (leaf and leaf:match("^%u"))
      add(spec, local_name or leaf, named and leaf or nil)
    end
  end
end

---Only cache direct, filename-based forwarding edges. The caller still
---computes visibility, aliases, transitive reachability and limits for
---each lookup. A custom resolver may depend on current symbol contents.
---@param index slp.index
---@param path string|core.doc
local function forwards(index, path)
  local cache = index.forward_cache
  if cache and cache.edges[path] then return cache.edges[path] end
  local file = index.files[path]
  local edges, weight = {}, 1
  for _, ref in ipairs(file and file.imports or {}) do
    if ref.forward and not ref.last then
      local targets = Imports.resolve(index, path, ref.spec)
      edges[#edges + 1] = { spec = ref.spec, targets = targets }
      weight = weight + 1
      for _ in pairs(targets) do
        weight = weight + 1
      end
    end
  end
  if
    weight > 2048
    or not file
    or Languages.rules_for(file.language).module_paths
  then
    return edges
  end
  if not cache or cache.weight + weight > 2048 then
    cache = { edges = {}, weight = 0 }
    index.forward_cache = cache
  end
  cache.edges[path] = edges
  cache.weight = cache.weight + weight
  return edges
end

---Keep the cached edges immutable, even when a cycle leads back to the
---importing file. Only the caller's path set includes transitive targets.
---@param index slp.index
---@param paths table
---@param included table
---@param level integer
---@param seen table
local function follow(index, paths, included, level, seen)
  if level > 16 then return end
  for path in pairs(paths) do
    if not seen[path] and seen.count < 128 then
      seen[path], seen.count = true, seen.count + 1
      for _, edge in ipairs(forwards(index, path)) do
        included[edge.spec] = true
        for target in pairs(edge.targets) do
          seen.extra[target] = true
        end
        follow(index, edge.targets, included, level + 1, seen)
      end
    end
  end
end

---Build the alias map, preferred files, included modules and opened scopes for
---one lookup.
---@param index slp.index
---@param file? slp.file
---@param line? integer
---@param visible table
---@param col? integer
---@param library? slp.index
function Imports.collect(index, file, line, visible, col, library)
  local imports, preferred, included, opened = {}, {}, {}, {}
  if not file then return imports, preferred, included, opened end
  local resolved = {}
  ---Record a binding under its local spelling at the import site.
  ---@param n integer
  ---@param spec string
  ---@param alias? string
  ---@param name? string
  ---@param default? boolean
  local function bind(n, spec, alias, name, default)
    if
      alias
      and visible[alias]
      and visible[alias].line ~= n
      and not Languages.rules_for(file.language).sigil_variables
    then
      return
    end
    included[spec] = true
    local paths = resolved[spec] or Imports.resolve(index, file.path, spec)
    -- A qualified type can be loaded by a package manager or autoloader.
    -- Its namespace is better evidence than a guessed directory layout.
    local qualified = Imports.canonical(spec)
    if not alias and index.namespaces[qualified] then
      opened[qualified] = true
    end
    if name then
      local exact = {}
      for tag in pairs(index.names[name] or {}) do
        if
          tag.scope
          and Imports.canonical(tag.scope) .. "." .. tag.name == qualified
        then
          exact[tag.path] = true
        end
      end
      if next(exact) then paths = exact end
    end
    if not resolved[spec] and library and not next(paths) then
      paths = Imports.resolve(library, file.path, spec, file.language)
      -- An interface can describe an already qualified API directly.
      -- A module file with an explicit export still controls its surface.
      if not name and not default then
        for target in pairs(paths) do
          if
            not library.files[target].export_scope
            and library:imported({
              paths = {},
              module = spec:match("([%w_]+)$"),
              qualified = qualified,
            })
          then
            -- Keep a directly imported SDK preferred even when the
            -- catalog supplies the shared module scope and other members.
            if library.files[target].external then preferred[target] = 1 end
            paths[target] = nil
          end
        end
      end
    end
    local source_index = library and library.files[next(paths)] and library
      or index
    if not resolved[spec] then
      for path in pairs(paths) do
        preferred[path] = 1
      end
      local seen = { count = 0, extra = {} }
      follow(source_index, paths, included, 1, seen)
      for target in pairs(seen.extra) do
        paths[target] = true
      end
    end
    resolved[spec] = paths
    for path in pairs(paths) do
      preferred[path] = preferred[path] or 2
    end
    if default or name then
      local path = next(paths)
      if path and not next(paths, path) then
        local source = source_index.files[path]
        if source and default then
          name = source.default_export
        elseif source and source.export_aliases then
          name = source.export_aliases[name] or name
        end
      end
    end
    if alias then
      imports[alias] = {
        name = name,
        paths = paths,
        line = n,
        qualified = qualified,
        module = spec:match("([%w_]+)$"),
      }
    end
  end
  for _, ref in ipairs(file.imports or {}) do
    if ref.line > line then break end
    if
      not ref.last
      or line < ref.last
      or (line == ref.last and (col or 1) < ref.stop)
    then
      bind(ref.line, ref.spec, ref.alias, ref.name, ref.default)
    end
  end
  return imports, preferred, included, opened
end

return Imports
