---Match relationships between names contributed by a host language.
---Node numbers are local to one file. Occurrences are ordered by opening
---position, so an ancestor's entire subtree occupies a single interval.

local Groups = {}

---Compile ancestor intervals or sibling positions into a membership test.
---@param nodes table
---@param relation? string
local function predicate(nodes, relation)
  local ids = {}
  if relation == "descendant" then
    -- Keep disjoint intervals. Nested matches add no more descendants.
    for _, node in ipairs(nodes) do
      if #ids == 0 or node[1] > ids[#ids] then
        ids[#ids + 1] = node[1]
        ids[#ids + 1] = node[3] == 0 and math.huge or node[3]
      end
    end
    ---@param node integer[]
    return function(node)
      local low, high = 1, #ids / 2
      while low <= high do
        local mid = math.floor((low + high) / 2)
        if node[1] <= ids[mid * 2 - 1] then
          high = mid - 1
        elseif node[1] > ids[mid * 2] then
          low = mid + 1
        else
          return true
        end
      end
    end
  end
  for _, node in ipairs(nodes) do
    if relation == "next" then
      if node[3] > 0 then ids[node[3] + 1] = node[2] end
    elseif relation == "following" then
      ids[node[2]] = ids[node[2]] or node[1]
    else
      ids[node[1]] = true
    end
  end
  if relation == "next" then
    ---@param node integer[]
    return function(node) return ids[node[1]] == node[2] end
  elseif relation == "following" then
    ---@param node integer[]
    return function(node) return ids[node[2]] and ids[node[2]] < node[1] end
  elseif relation == "child" then
    ---@param node integer[]
    return function(node) return ids[node[2]] end
  end
  ---@param node integer[]
  return function(node) return ids[node[1]] end
end

---Visit live and stored contributions, respecting the active parent selection.
---@param index slp.index
---@param query slp.query
---@param parents? table
---@param kind string
---@param text string
---@param exact? boolean
---@param accept function
local function visit(index, query, parents, kind, text, exact, accept)
  local path = query.path
  local needle = text:lower()
  ---Test whether this source still contributes live entries.
  ---@param file slp.file
  local function live(file)
    local names = file.contributions and file.contributions[kind]
    if not names then return end
    if exact then
      if not names[text] then return end
      accept(names[text])
      return true
    end
    for name, tag in pairs(names) do
      if name:sub(1, #needle):lower() == needle then accept(tag) end
    end
  end
  local files = (index.live or index).files
  -- A local group is more specific than similarly named groups in other
  -- templates. Standalone consumers can combine several matching files.
  if not parents and files[path] and live(files[path]) then return end
  for target, file in pairs(files) do
    if parents and parents[target] or not parents and target ~= path then
      live(file)
    end
  end
  for _, reader in pairs(index.readers) do
    reader:contributions(
      index.files,
      parents,
      kind,
      text,
      exact,
      accept,
      query.automatic
    )
  end
end

---Nil leaves ordinary project lookup available for an unknown root.
---An empty result below a known group must stay empty.
---@param index slp.index
---@param query slp.query
---@param text string
---@param exact? boolean
function Groups.lookup(index, query, text, exact)
  -- A context can customize ordinary declarations without selecting
  -- occurrences contributed by another language.
  if query.groups.project then return end
  local parents
  local source = query.groups.source
  for _, step in ipairs(query.groups) do
    local matches, known = {}
    visit(index, query, parents, step.kind, step.name, true, function(tag)
      known = true
      local test = parents and parents[tag.path]
      local nodes = {}
      for _, node in ipairs(tag.extra.occurrences) do
        if
          (not test or test(node))
          and (not step.matches or step.matches(node[6], tag))
        then
          nodes[#nodes + 1] = node
        end
      end
      if #nodes > 0 then matches[tag.path] = predicate(nodes, step.relation) end
    end)
    if not next(matches) then
      if parents or known then return {} end
      return
    end
    parents = matches
  end
  local names, needle, count = {}, text:lower(), 0
  ---Consider only contributions matching this relationship and query.
  ---@param tag slp.tag
  local function add(tag)
    local test = parents and parents[tag.path]
    local seen, line, col = {}
    ---Report a matching spelling and its position inside the contribution.
    ---@param name string
    ---@param offset? integer
    local function emit(name, offset)
      if
        seen[name]
        or (exact and name ~= text)
        or name:sub(1, #needle):lower() ~= needle
      then
        return
      end
      -- One source row may contain many different details. Keep room for
      -- an exact spelling even when a broad lookup hits the sample limit.
      if count >= 2048 and name ~= text then return end
      count = count + 1
      seen[name] = true
      local item = {
        name = name,
        kind = query.phrase,
        line = line,
        col = col + (offset or 0),
        declaration = source and name or tag.declaration,
      }
      local entries = names[name] or {}
      entries[setmetatable(item, { __index = tag })] = true
      names[name] = entries
    end
    for _, node in ipairs(tag.extra.occurrences) do
      if not test or test(node) then
        -- An earlier occurrence may be outside the matching group.
        if not source then
          line, col = node[4], node[5]
          emit(tag.name)
          break
        elseif node[6] then
          line, col = node[7], node[8]
          source.project(node[6], emit)
        end
      end
    end
  end
  if source then
    visit(index, query, parents, source.kind, source.name, true, add)
  else
    visit(index, query, parents, query.phrase, text, exact, add)
  end
  return names
end

return Groups
