---Build a single level of a call hierarchy. All source paths come from live
---documents or the worker's published files, never from a query result alone.

local utf8 = require "utf8extra"
local Counterpart = require "plugins.slp.navigation.counterpart"
local References = require "plugins.slp.navigation.references"

local Calls = {}

---Test whether a reference position lies within a callable's body.
---@param tag slp.tag
---@param site slp.tag
local function contains(tag, site)
  return tag.last
    and (tag.line < site.line or tag.line == site.line and tag.col < site.col)
    and (
      tag.last > site.line
      or tag.last == site.line and (tag.stop or math.huge) > site.col
    )
end

---A scanner visits calls in source order. Walk the enclosing ranges once
---per file, including nested functions declared on the same line.
---@param file slp.file
local function enclosing(file)
  local ranges, stack, next_range = {}, {}, 1
  for _, list in ipairs { file.tags, file.locals } do
    for _, tag in ipairs(list) do
      if tag.last and tag.col and (tag.signature or tag.kind == "function") then
        ranges[#ranges + 1] = tag
      end
    end
  end
  ---Order call sites by source position.
  ---@param a table
  ---@param b table
  local function before(a, b)
    if a.line ~= b.line then return a.line < b.line end
    return a.col < b.col
  end
  table.sort(ranges, before)
  local previous
  ---@param site table
  return function(site)
    if previous and before(site, previous) then
      stack, next_range = {}, 1
    end
    previous = site
    while ranges[next_range] and before(ranges[next_range], site) do
      local tag = ranges[next_range]
      if contains(tag, site) then stack[#stack + 1] = tag end
      next_range = next_range + 1
    end
    while #stack > 0 and not contains(stack[#stack], site) do
      stack[#stack] = nil
    end
    return stack[#stack]
  end
end

---Generate a stable identity for a source position.
---@param tag slp.tag
local function key(tag)
  return tostring(tag.path) .. "\0" .. tag.line .. ":" .. (tag.col or 1)
end

---Visit callers whose indexed calls resolve to the requested declaration.
---@param indexes table
---@param target slp.tag
---@param visit function
---@param checkpoint function
local function incoming(indexes, target, visit, checkpoint)
  local seen = {}
  for _, index in ipairs(indexes) do
    ---Check that the caller's file still matches its indexed state.
    ---@param file slp.file
    ---@param stamp? string
    local function check(file, _, stamp)
      checkpoint()
      if
        seen[file.path]
        or target.access == "local" and target.path ~= file.path
      then
        return
      end
      local names = { [target.name] = true }
      for _, import in ipairs(file.imports) do
        if import.name == target.name and import.alias then
          names[import.alias] = true
        end
      end
      local refs = file.references
      for _, ref in ipairs(refs) do
        if ref.kind == "call" and names[ref.name] then
          seen[file.path] = true
          visit(index, file, stamp, names, nil, refs)
          return
        end
      end
    end
    if target.access == "local" then
      local file = index.files[target.path]
      if file then check(file, nil, file.stamp) end
      return
    end
    local live = {}
    for _, file in pairs((index.live or index).files) do
      if file.buffer then live[#live + 1] = file end
    end
    for _, file in ipairs(live) do
      check(file)
    end
    -- An import can spell the target once and call only its alias.
    for _, reader in pairs(index.readers) do
      reader:occurrences(target.name, check, checkpoint, true)
    end
  end
end

---Resolve calls within the target body to their destination declarations.
---@param indexes table
---@param target slp.tag
---@param visit function
---@param checkpoint? function
local function outgoing(indexes, target, visit, checkpoint)
  local bodies = { target }
  if Counterpart.declaration(target) then
    bodies = Counterpart.matches(indexes, target, false, checkpoint)
  end
  for _, body in ipairs(bodies) do
    for _, index in ipairs(indexes) do
      local file = index.files[body.path]
      if file and file.language == body.language then
        visit(index, file, file.stamp, nil, body)
        break
      end
    end
  end
end

---Group call sites by their related callable and report unresolved sites.
---@param workspace slp.workspace
---@param indexes table
---@param target slp.tag
---@param direction string
---@param checkpoint? function
function Calls.collect(workspace, indexes, target, direction, checkpoint)
  local groups, rows, seen = {}, {}, {}
  local skipped = 0
  ---Attach the call site to its resolved caller or callee.
  ---@param tag slp.tag
  ---@param site slp.tag
  ---@param text string
  local function add(tag, site, text)
    local id = key(site)
    if seen[id] then return end
    seen[id] = true
    local owner = tag and key(tag) or tostring(site.path)
    local row = groups[owner]
    if not row then
      row = { tag = tag, path = site.path, sites = {} }
      groups[owner] = row
      rows[#rows + 1] = row
    end
    row.sites[#row.sites + 1] = {
      path = site.path,
      line = site.line,
      col = site.col,
      name = site.name,
      kind = "call",
      language = site.language,
      text = utf8.clean(text:match("^%s*(.-)%s*$"):sub(1, 200)),
    }
  end
  ---Inspect the relevant calls in one source file.
  ---@param index slp.index
  ---@param file slp.file
  ---@param stamp? string
  ---@param names table
  ---@param body slp.tag
  ---@param refs slp.tag[]
  local function visit(index, file, stamp, names, body, refs)
    local src = References.source(workspace, index, file, stamp, checkpoint)
    if not src then
      skipped = skipped + 1
      return
    end
    local owner_at = enclosing(src.doc.slp_file)
    for _, site in ipairs(refs or src.doc.slp_file.references) do
      checkpoint()
      if
        site.kind == "call"
        and (not names or names[site.name])
        and (not body or contains(body, site))
      then
        local text = src.original[site.line]
        local owner = owner_at(site)
        if
          text
          and text:sub(site.col, site.col + #site.name - 1) == site.name
          and (not body or References.same(owner, body))
        then
          local called =
            References.resolve(src, site.name, site.line, site.col, nil, true)
          if
            called
            and (called.signature or called.kind == "function")
            and not called.library
            and not called.interface
          then
            if body then
              add(called, site, text)
            elseif References.same(target, called) then
              add(owner, site, text)
            end
          end
        end
      end
    end
  end
  local scan = direction == "incoming" and incoming or outgoing
  scan(indexes, target, visit, checkpoint)
  table.sort(rows, function(a, b)
    local left, right = a.tag and a.tag.name or "", b.tag and b.tag.name or ""
    if left ~= right then return left < right end
    return key(a.tag or a.sites[1]) < key(b.tag or b.sites[1])
  end)
  return rows, skipped
end

return Calls
