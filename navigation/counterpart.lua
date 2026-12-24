---Pair declarations with definitions using indexed identities. File pairing is
---separate so a user can switch files even on a blank line or in a comment.

local common = require "core.common"
local Context = require "plugins.slp.analysis.context"
local Imports = require "plugins.slp.analysis.imports"
local Languages = require "plugins.slp.protocol.languages"

local Counterpart = {}

---Identify a declaration without an implementation body.
---@param tag slp.tag
function Counterpart.declaration(tag)
  return tag.kind == "prototype"
    or tag.kind == "declaration"
    or (tag.kind == "constructor" or tag.kind == "destructor") and not tag.last
    or Languages.type_family(tag) and not tag.last
    or false
end

---Determine the owner used to pair declarations with qualified definitions.
---@param tag slp.tag
local function declaration_scope(tag)
  return tag.extra and tag.extra.declaration_scope or tag.scope
end

---Check whether the two declarations can describe the same callable.
---@param a slp.tag
---@param b slp.tag
function Counterpart.compatible(a, b)
  if a.name ~= b.name or declaration_scope(a) ~= declaration_scope(b) then
    return false
  end
  local family = Languages.type_family(a)
  if family then return family == Languages.type_family(b) end
  if not a.signature or not b.signature then return false end
  local key = Languages.rules_for(a.language).signature_key
  if key then
    local first, second = key(a), key(b)
    if first and second then return first == second end
  end
  if a.signature == b.signature then return true end
  local left, right = a.parameters, b.parameters
  if not left or not right or #left ~= #right then return false end
  for i, arg in ipairs(left) do
    if not arg.typeref or arg.typeref ~= right[i].typeref then return false end
  end
  return true
end

---A shared header can have a record in two indexes. A live buffer always
---takes precedence over a second scan of its saved contents.
---@param indexes table
---@param source slp.tag
---@param declaration boolean
---@param checkpoint? function
function Counterpart.matches(indexes, source, declaration, checkpoint)
  local results, seen = {}, {}
  for _, index in ipairs(indexes) do
    for tag in pairs(index.names[source.name] or {}) do
      if checkpoint then checkpoint() end
      local active = indexes[1].files[tag.path]
      if
        not (index ~= indexes[1] and active and active.buffer)
        and not tag.library
        and not tag.interface
        and (tag.path == source.path or tag.access ~= "local" and source.access ~= "local")
        and Counterpart.declaration(tag) == declaration
        and Counterpart.compatible(source, tag)
      then
        local key = tostring(tag.path)
          .. ":"
          .. tag.line
          .. ":"
          .. (tag.col or 1)
        if not seen[key] then
          seen[key] = true
          results[#results + 1] = tag
        end
      end
    end
  end
  table.sort(results, function(a, b)
    if a.path ~= b.path then return tostring(a.path) < tostring(b.path) end
    if a.line ~= b.line then return a.line < b.line end
    return (a.col or 1) < (b.col or 1)
  end)
  return results
end

---Classify a file using its language's header and source policies.
---@param file slp.file
local function file_role(file)
  if file and not file.library then
    return Languages.file_role(file.language, file.path)
  end
end

---Remove the filename extension for source and header pairing.
---@param path string
local function stem(path) return (common.basename(path):gsub("%.[^.]+$", "")) end

---Collect candidate counterparts without assuming the current build platform.
---@param indexes table
---@param file slp.file
---@param checkpoint function
function Counterpart.files(indexes, file, checkpoint)
  local role = file_role(file)
  if not role then return {}, "No header and source pairing for this file" end
  local origin, candidates, results = file.path, {}, {}
  ---Rank a candidate file by the evidence that it belongs to this pair.
  ---@param other table
  ---@param points integer
  local function add(other, points)
    local kind = file_role(other)
    if not kind or kind == role or other.path == origin then return end
    local path = other.path
    local item = candidates[path]
    if not item then
      item = {
        path = path,
        name = common.basename(path),
        switch_file = true,
        line = 1,
        col = 1,
        kind = kind,
        language = other.language,
        score = 0,
      }
      candidates[path] = item
      results[#results + 1] = item
    end
    item.score = item.score + points
  end
  local base = stem(origin)
  for _, index in ipairs(indexes) do
    -- Take a snapshot before yielding. Opening another document can change
    -- the file map between frames.
    local paths = {}
    for path in pairs(index.files) do
      paths[#paths + 1] = path
    end
    for _, path in ipairs(paths) do
      checkpoint()
      if type(path) == "string" and stem(path) == base then
        add(
          index.files[path],
          common.dirname(path) == common.dirname(origin) and 5 or 4
        )
      end
    end
  end
  for _, tag in ipairs(file.tags) do
    if tag.signature or Languages.type_family(tag) then
      for _, other in
        ipairs(
          Counterpart.matches(
            indexes,
            tag,
            not Counterpart.declaration(tag),
            checkpoint
          )
        )
      do
        for _, index in ipairs(indexes) do
          if index.files[other.path] then
            add(index.files[other.path], 8)
            break
          end
        end
      end
    end
    checkpoint()
  end
  -- Includes rank otherwise plausible candidates. An arbitrary dependency
  -- alone is insufficient evidence that it is the matching file.
  for _, item in ipairs(results) do
    local from = role == "header" and item.path or origin
    local to = role == "header" and origin or item.path
    for _, index in ipairs(indexes) do
      local source = index.files[from]
      for _, ref in ipairs(source and source.imports or {}) do
        if Imports.resolve(index, from, ref.spec)[to] then
          item.score = item.score + 3
          break
        end
      end
    end
    checkpoint()
  end
  table.sort(results, function(a, b)
    if a.score ~= b.score then return a.score > b.score end
    return a.path < b.path
  end)
  return results, "No matching indexed header or source file"
end

---Choose declaration, implementation or file targets for the current caret.
---@param indexes table
---@param doc core.doc
---@param line integer
---@param col integer
---@param file_only? boolean
---@param checkpoint? function
function Counterpart.toggle(indexes, doc, line, col, file_only, checkpoint)
  local index = indexes[1]
  local path = doc.abs_filename or doc.slp_source or doc
  local file = index.files[path]
  if not file_only then
    local name, first, _, receiver, _, query =
      Context.symbol(index, doc, line, col)
    if name then
      -- At a declaration, use its exact position even for same-line overloads.
      for _, tag in ipairs(file.tags) do
        if
          tag.line == line
          and tag.col == first
          and tag.name == name
          and (tag.signature or Languages.type_family(tag))
        then
          return Counterpart.matches(
            indexes,
            tag,
            not Counterpart.declaration(tag),
            checkpoint
          ),
            "No matching declaration or implementation for " .. name,
            name
        end
      end
      if
        query
        and not query.invalid_access
        and (receiver or not query.visible[name])
      then
        local declarations, bodies = {}, {}
        for _, tag in ipairs(index:definitions(name, path, receiver, query)) do
          if tag.signature or Languages.type_family(tag) then
            local list = Counterpart.declaration(tag) and declarations or bodies
            list[#list + 1] = tag
          end
        end
        if #declarations + #bodies > 0 then
          return #declarations > 0 and declarations or bodies, nil, name
        end
      end
    end
  end
  return Counterpart.files(indexes, file, checkpoint)
end

return Counterpart
