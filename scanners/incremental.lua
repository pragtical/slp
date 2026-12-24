---Restart at a boundary certified by the language scanner and stop only
---when the parser, lexer and embedding states agree with the saved suffix.

local Scanner = require "plugins.slp.scanners.scanner"
local Index = require "plugins.slp.index.symbols"
local Languages = require "plugins.slp.protocol.languages"

local Incremental = {}

---Keep references to immutable strings, independent of the editor's mutable
---line array. This also handles undo, multiple carets and coalesced changes.
---@param lines string[]
---@param map? table
---@param boundaries? table
---@param checkpoint? function
function Incremental.snapshot(lines, map, boundaries, checkpoint)
  if not boundaries or not (map or boundaries[1]) then return end
  local copy = {}
  for i = 1, #lines do
    copy[i] = lines[i]
    if checkpoint and i % 4096 == 0 then checkpoint() end
  end
  return { lines = copy, map = map, boundaries = boundaries }
end

---Count the unchanged leading lines shared with a saved snapshot.
---@param saved table
---@param lines string[]
function Incremental.prefix(saved, lines)
  local last = math.min(#saved.lines, #lines)
  for i = 1, last do
    if saved.lines[i] ~= lines[i] then return i - 1 end
  end
  return last
end

---Locate the last record preceding the edit. A scanner may emit a parent
---after its children, but never defers an emission across a restart point.
---@param list table
---@param line integer
local function through(list, line)
  local low, high = 0, #list
  while low < high do
    local mid = math.ceil((low + high) / 2)
    if list[mid].line <= line then
      low = mid
    else
      high = mid - 1
    end
  end
  return low
end

---Test whether an interval contains only whitespace.
---@param lines string[]
---@param first integer
---@param last integer
local function blank(lines, first, last)
  for i = first, last do
    if lines[i]:find("%S") then return false end
  end
  return true
end

---Find the old and new ranges affected by an edit.
---@param saved table
---@param lines string[]
local function interval(saved, lines)
  local ends, old = saved.boundaries, saved.lines
  local delta = #lines - #old
  local prefix = Incremental.prefix(saved, lines)
  local last = #old
  while
    last > prefix
    and last + delta > prefix
    and old[last] == lines[last + delta]
  do
    last = last - 1
  end
  -- Always start with a known incoming lexer state, even on append.
  if prefix == #old then prefix = math.max(0, prefix - 1) end
  local start = ends[through(ends, prefix)]
  local first = start and start.line + 1 or 1
  local guards = start and start.guards
  local prior = through(ends, last)
  local finish = ends[prior]
  local edge = finish and finish.line or 0
  -- A complete declaration inserted between two others doesn't need to
  -- consume the next one. It may even belong to a different conditional.
  if last - first >= Scanner.cache_limit then return end
  if not blank(old, edge + 1, last) then
    finish = ends[prior + 1]
    if not finish then return end
    last = finish.line
  end
  if (finish and finish.guards) ~= guards then return end
  local stop = last + delta
  if math.max(stop, last) - first >= Scanner.cache_limit then return end
  return { first = first, last = stop, guards = guards }, last, delta
end

---A change to one arm of a conditional may affect declarations in every
---alternative. Rebuild those groups together, including unchanged siblings.
---@param tags slp.tag[]
---@param kinds table
---@param first integer
---@param last integer
local function grouped(tags, kinds, first, last)
  if not kinds then return false end
  for i = first, last do
    if kinds[tags[i].kind] then return true end
  end
end

---Prepare the edit in private arrays. Nothing in the published index or
---document is changed if the coroutine is cancelled at a checkpoint.
---@param state table
---@param lines string[]
---@param map? table
---@param checkpoint? function
function Incremental.scan(state, lines, map, checkpoint)
  local saved = state.snapshot
  if not saved or not saved.boundaries[1] or not state.files then return end
  if
    state.files[state.language].private
    or (#saved.lines > Scanner.cache_limit) ~= (#lines > Scanner.cache_limit)
  then
    return
  end
  local range, last, delta = interval(saved, lines)
  if not range then return end
  if last == 0 or range.last == 0 then
    -- The untouched suffix gains or loses first-line status.
    for _, pattern in ipairs(Languages.rules(state.language).patterns) do
      if pattern.first_line then return end
    end
  end
  if saved.map and not map then return end
  if map and not map:plain(saved.map, range, last, checkpoint) then return end
  local host = state.language
  local cache = state.rows[host]
  local rows, ends = {}, {}
  range.incoming = cache[range.first].incoming
  local tags, refs, locals, imports = Scanner.scan(
    host,
    lines,
    rows,
    checkpoint,
    { path = state.path, boundaries = ends, range = range }
  )
  local finish = ends[#ends]
  if
    range.invalid
    or finish and finish.guards ~= range.guards
    or not blank(lines, finish and finish.line + 1 or range.first, range.last)
    or last < #saved.lines and range.outgoing ~= cache[last + 1].incoming
  then
    return
  end
  -- Imports can change derived types and re-exports outside this region.
  local old_imports = state.files[host].imports
  if
    #imports > 0
    or through(old_imports, last) ~= through(old_imports, range.first - 1)
  then
    return
  end
  if range.guards then
    local rules = Languages.rules(host).conditionals
    local previous = state.files[host].tags
    if
      grouped(tags, rules.reference_kinds, 1, #tags)
      or grouped(
        previous,
        rules.reference_kinds,
        through(previous, range.first - 1) + 1,
        through(previous, last)
      )
    then
      return
    end
  end
  Index.order_tags(tags)
  for _, list in ipairs { tags, refs, locals } do
    for _, tag in ipairs(list) do
      tag.path, tag.language = state.path, host
    end
  end
  return {
    range = range,
    last = last,
    delta = delta,
    rows = rows,
    boundaries = ends,
    tags = tags,
    references = refs,
    locals = locals,
    imports = imports,
  }
end

---Compare the state at a candidate boundary before reusing downstream symbols.
---@param a table
---@param b table
local function same(a, b)
  if a == b then return true end
  if type(a) ~= "table" or type(b) ~= "table" then return false end
  for key, value in pairs(a) do
    if not same(value, b[key]) then return false end
  end
  for key in pairs(b) do
    if a[key] == nil then return false end
  end
  return true
end

---Adjust the affected rows by the edit's line delta.
---@param list table
---@param first integer
---@param last integer
---@param delta integer
local function shift(list, first, last, delta)
  if delta == 0 then return end
  for i = first, #list do
    local item = list[i]
    item.line = item.line + delta
    if item.last then item.last = item.last + delta end
    if item.body_line then item.body_line = item.body_line + delta end
    local extra = item.extra
    if extra and extra.reference_group and extra.reference_group > last then
      extra.reference_group = extra.reference_group + delta
    end
  end
end

---Move only the suffix. On the editor's LuaJIT, a tight loop stays in
---compiled code even when there are hundreds of thousands of cached rows.
---@param list table
---@param last integer
---@param delta integer
local function move_suffix(list, last, delta)
  if delta > 0 then
    for i = #list, last + 1, -1 do
      list[i + delta] = list[i]
    end
  elseif delta < 0 then
    local size = #list
    for i = last + 1, size do
      list[i + delta] = list[i]
    end
    for i = size + delta + 1, size do
      list[i] = nil
    end
  end
end

---Replace the affected segment of one record list with its rescanned entries.
---@param list table
---@param edit table
---@param key string
local function splice(list, edit, key)
  local start = through(list, edit.range.first - 1)
  local stop = through(list, edit.last)
  shift(list, stop + 1, edit.last, edit.delta)
  local entries = edit[key]
  move_suffix(list, stop, #entries - (stop - start))
  for i, entry in ipairs(entries) do
    list[start + i] = entry
  end
end

---The outline and name buckets hold the actual tag objects. Keep them for
---body-only edits, even when line numbers move.
---@param file slp.file
---@param edit table
local function unchanged(file, edit)
  local start = through(file.tags, edit.range.first - 1)
  local stop = through(file.tags, edit.last)
  if stop - start ~= #edit.tags then return false end
  for i, tag in ipairs(edit.tags) do
    local old = file.tags[start + i]
    local line, last = tag.line, tag.last
    tag.line, tag.last = old.line, old.last
    local match = same(tag, old)
    tag.line, tag.last = line, last
    if not match then return false end
  end
  for i, tag in ipairs(edit.tags) do
    local old = file.tags[start + i]
    old.line, old.last = tag.line, tag.last
  end
  shift(file.tags, stop + 1, edit.last, edit.delta)
  return true
end

---Apply a verified edit to the snapshot, projected lines and file records.
---@param state table
---@param lines string[]
---@param map? table
---@param edit table
function Incremental.commit(state, lines, map, edit)
  local saved = state.snapshot
  local range, delta = edit.range, edit.delta
  if map then
    move_suffix(saved.map.rows, edit.last, delta)
    map:commit(saved.map, range)
  end
  saved.map = map
  move_suffix(saved.lines, edit.last, delta)
  for i = range.first, range.last do
    saved.lines[i] = lines[i]
  end
  splice(saved.boundaries, edit, "boundaries")
  local file = state.files[state.language]
  local stable = unchanged(file, edit)
  if not stable then
    -- Keep the old list intact until Index:replace unlinks its entries.
    local tags = table.move(file.tags, 1, #file.tags, 1, {})
    splice(tags, edit, "tags")
    file = {
      path = file.path,
      language = file.language,
      languages = file.languages,
      buffer = true,
      sorted = true,
      tags = tags,
      locals = file.locals,
      references = file.references,
      imports = file.imports,
    }
  end
  for _, key in ipairs { "locals", "references", "imports" } do
    splice(file[key], edit, key)
  end
  file.variable_writes, file.snapshot, file.scope_window = nil, nil, nil
  file.change_id = state.id
  local rows = state.rows[state.language]
  move_suffix(rows, edit.last, delta)
  for i, row in ipairs(edit.rows) do
    rows[range.first + i - 1] = row
  end
  for language, guest in pairs(state.files) do
    if language ~= state.language then
      guest.change_id = state.id
      if delta ~= 0 then
        guest.scope_window = nil
        for _, list in ipairs {
          guest.tags,
          guest.locals,
          guest.references,
          guest.imports,
        } do
          shift(list, through(list, edit.last) + 1, edit.last, delta)
        end
        local cache = state.rows[language]
        move_suffix(cache, edit.last, delta)
        for i = 1, delta do
          cache[edit.last + i] = cache[edit.last] or cache[range.last + 1]
        end
      end
    end
  end
  return file, stable
end

return Incremental
