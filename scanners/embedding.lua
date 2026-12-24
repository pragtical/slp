---Map byte ranges to language-specific views of a document. Only the
---projections go through the regular scanner. The real document owns edits.

local Languages = require "plugins.slp.protocol.languages"

local Embedding = {}
Embedding.__index = Embedding

---Pick the leftmost opening marker, breaking ties in declaration order.
---A pair without a language shields e.g. host comments and strings.
---@param spec table
---@param text string
---@param state? table
---@param emit function
---@param line integer
---@param path? string
function Embedding.markers(spec, text, state, emit, line, path)
  local pos = 1
  -- Avoid searching the same long suffix for every quoted string.
  local pending = #text > 256 and {}
  while pos <= #text do
    if not state then
      local first, last, selected, capture
      for _, rule in ipairs(spec) do
        local cached = pending and pending[rule]
        local a, b, value
        if cached and cached[1] >= pos then
          if cached[1] <= #text then
            a, b, value = cached[1], cached[2], cached[3]
          end
        elseif pos == 1 or rule.open:sub(1, 1) ~= "^" then
          a, b, value = text:find(rule.open, pos)
          if pending then pending[rule] = { a or #text + 1, b, value } end
        end
        if a and (not first or a < first) then
          first, last, selected, capture = a, b, rule, value
          if first == pos then break end
        end
      end
      if not first then break end
      assert(last >= first, "Empty embedding opener")
      local language, close = selected.language, selected.close
      if selected.resolve then
        local target, ending =
          selected.resolve(capture, text, first, last, line, path)
        language, close = target, ending or close
      end
      state = {
        language = language,
        close = close,
        escape = selected.escape,
        mode = selected.lookup_only and "lookup",
      }
      pos = last + 1
    end
    local start, stop = text:find(state.close, pos)
    if state.escape then
      while start do
        assert(stop >= start, "Empty embedding closer")
        local i = start
        while i > pos and text:sub(i - 1, i - 1) == state.escape do
          i = i - 1
        end
        if (start - i) % 2 == 0 then break end
        start, stop = text:find(state.close, stop + 1)
      end
    end
    if state.language then
      emit(pos, start or #text + 1, state.language, state.mode)
    end
    if not start then return state end
    assert(stop >= start, "Empty embedding closer")
    pos, state = stop + 1, nil
  end
  return state
end

---Keep newline characters and byte columns even when masking UTF-8.
---@param text string
local function blank(text)
  if text:sub(-1) == "\n" then return string.rep(" ", #text - 1) .. "\n" end
  return string.rep(" ", #text)
end

local render

---Overlay selected spans on a projected line without moving source columns.
---@param text string
---@param spans table
---@param language? string
---@param source string
---@param lookup? boolean
---@param region? table
local function overlay(text, spans, language, source, lookup, region)
  local parts, pos = {}, 1
  for _, span in ipairs(spans) do
    parts[#parts + 1] = text:sub(pos, span.first - 1)
    local body = source:sub(span.first, span.stop - 1)
    if span.lookup_only and not lookup then
      body = blank(body)
    elseif language and span.inner then
      body = render(span.inner, language, lookup, region)
    elseif
      not language
      or language ~= span.language
      or span.hidden
      or lookup and span.region ~= region
    then
      body = blank(body)
    end
    parts[#parts + 1] = body
    pos = span.stop
  end
  parts[#parts + 1] = text:sub(pos)
  return table.concat(parts)
end

---Render one row for the requested language and optional region.
---@param row table
---@param language string
---@param lookup? boolean
---@param region? table
render = function(row, language, lookup, region)
  local text = not region and language == row.base and row.text
    or blank(row.text)
  for i = row.count, 1, -1 do
    if row[i] then
      text = overlay(text, row[i], language, row.text, lookup, region)
    end
  end
  return text
end

---Outer template rules run first. The underlying document grammar sees
---whitespace where a higher-priority region interrupted it.
---@param map table
---@param text string
---@param line integer
---@param incoming? table
local function scan_row(map, text, line, incoming)
  local row =
    { text = text, incoming = incoming, count = #map.layers, base = map.base }
  local source = text
  for i, spec in ipairs(map.layers) do
    local spans
    ---Read ahead without advancing the current embedding scan.
    ---@param offset integer
    local function ahead(offset)
      if offset < 1 or offset > 128 then return end
      row.lookahead = true
      return map.source[line + offset]
    end
    ---Record a guest range using byte positions in the host line.
    ---@param first integer
    ---@param stop integer
    ---@param language? string
    ---@param mode string|table
    ---@param exclusive? boolean
    local function emit(first, stop, language, mode, exclusive)
      assert(first >= 1 and first <= stop and stop <= #text + 1)
      spans = spans or {}
      assert(
        not spans[#spans] or first >= spans[#spans].stop,
        "Overlapping embeddings"
      )
      local span = {
        first = first,
        stop = stop,
        language = language,
        hidden = mode == true,
        lookup_only = mode == "lookup",
        region = type(mode) == "table" and mode or nil,
        exclusive = exclusive,
      }
      spans[#spans + 1] = span
      if
        not span.hidden
        and spec.nested
        and spec.nested[language]
        and map.depth < 4
      then
        local child = map.children[language]
        if child == nil then
          child = Embedding.new(language, {}, nil, nil, map.depth + 1) or false
          map.children[language] = child
        end
        if child then
          local prior = first == 1 and incoming and incoming.child
          local body = text:sub(first, stop - 1)
          span.inner = scan_row(
            child,
            body,
            line,
            prior and prior.language == language and prior.state or nil
          )
          if stop == #text + 1 and span.inner.outgoing then
            row.outgoing = row.outgoing or {}
            row.outgoing.child =
              { language = language, state = span.inner.outgoing }
          end
        end
      end
    end
    ---A host can supply names to another language without switching the
    ---caret into that language. Keep these offsets local to the cached row.
    ---@param targets table
    ---@param kind string
    ---@param first integer
    ---@param stop integer
    ---@param marker string
    ---@param options table
    local function offer(targets, kind, first, stop, marker, options)
      assert(first >= 1 and first < stop and stop <= #source + 1)
      -- A masked expression abutting the name makes it only a fragment.
      if
        source ~= text
        and source:sub(math.max(1, first - 1), stop)
          ~= text:sub(math.max(1, first - 1), stop)
      then
        return
      end
      local name = source:sub(first, stop - 1)
      local owner = options and options.detail_for
      row.offers = row.offers or {}
      row.offers[#row.offers + 1] = {
        targets = targets,
        name = owner or (options and options.fold and name:lower() or name),
        hidden = options and options.hidden,
        detail = owner and name,
        kind = kind,
        col = first,
        marker = marker,
      }
    end
    ---Store boundaries with the cached row, not a mutable stack in the
    ---lexer state. Earlier edits may reparent otherwise unchanged names.
    ---@param targets table
    ---@param name string
    ---@param kind string
    ---@param col integer
    local function group(targets, name, kind, col)
      row.offers = row.offers or {}
      row.offers[#row.offers + 1] = {
        targets = targets,
        name = name,
        kind = kind,
        col = col,
        group = true,
      }
    end
    local state = (spec.scan or Embedding.markers)(
      spec,
      source,
      incoming and incoming[i],
      emit,
      line,
      map.path,
      ahead,
      offer,
      group
    )
    if state then
      row.outgoing = row.outgoing or {}
      row.outgoing[i] = state
      if type(state) == "table" and state.outline then
        row.block = state.outline
      end
    end
    if spans then
      row[i] = spans
      if i < #map.layers then source = overlay(source, spans, nil, source) end
    end
  end
  return row
end

---Initialize a region map that can be filled incrementally up to the requested
---line.
---@param host string
---@param lines string[]
---@param path? string
---@param cache? table
---@param depth? integer
function Embedding.new(host, lines, path, cache, depth)
  local base, layers, seen = host, {}, {}
  while not seen[base] do
    seen[base] = true
    local spec = Languages.rules_for(base).embeddings
    if not spec or spec.enabled and not spec.enabled(path) then break end
    layers[#layers + 1] = spec
    if not spec.base then break end
    base = spec.base
  end
  if #layers == 0 then return end
  return setmetatable({
    host = host,
    base = base,
    source = lines,
    path = path,
    layers = layers,
    depth = depth or 0,
    children = {},
    rows = {},
    cache = cache,
    through = 0,
    collected = 0,
    active = { [base] = true },
    offers = {},
    groups = {},
  }, Embedding)
end

---Number groups in source order. An occurrence records its group, parent,
---final descendant and source position. Zero as the end means still open.
---No occurrence needs a copy of its entire ancestry.
---@param map table
---@param language? string
---@param item table
local function boundary(map, language, item)
  local stack = map.groups[language]
  if not stack then
    stack = { count = 0 }
    map.groups[language] = stack
  end
  if item.kind then
    stack.count = stack.count + 1
    local parent = stack[#stack]
    stack[#stack + 1] = {
      name = item.name,
      id = stack.count,
      parent = parent and parent.id or 0,
    }
    return
  end
  for i = #stack, math.max(1, #stack - 127), -1 do
    if stack[i].name == item.name then
      for j = #stack, i, -1 do
        for _, entry in ipairs(stack[j]) do
          entry[3] = stack.count
        end
        stack[j] = nil
      end
      return
    end
  end
end

---Keep one tag per spelling and kind, but preserve all its locations.
---@param map table
---@param language? string
---@param item table
---@param line integer
---@param offset integer
local function contribute(map, language, item, line, offset)
  if item.group then
    boundary(map, language, item)
    if not item.kind then return end
  end
  local names = map.offers[language]
  if not names then
    names = {}
    map.offers[language] = names
  end
  local key = item.kind .. "\0" .. item.name
  local tag = names[key]
  local stack = map.groups[language]
  local node = stack and stack[#stack]
  -- A detail may start on a later row than its name. Bind it only while
  -- collecting rows, so editing a value never mutates a cached event.
  if item.detail then
    local entries = tag and tag.extra.occurrences
    local entry = entries and entries[#entries]
    if node and entry and entry[1] == node.id and not entry[6] then
      entry[6], entry[7], entry[8] = item.detail, line, offset + item.col
    end
    return
  end
  if not tag then
    tag = {
      name = item.name,
      kind = item.kind,
      line = line,
      col = offset + item.col,
      declaration = (item.marker or "") .. item.name,
      outline = false,
      indexed = item.group or item.hidden,
      extra = { contributed = true },
    }
    names[key] = tag
  end
  if node then
    local occurrences = tag.extra.occurrences or {}
    tag.extra.occurrences = occurrences
    local previous = occurrences[#occurrences]
    if previous and previous[1] == node.id then return end
    local entry = { node.id, node.parent, 0, line, offset + item.col }
    occurrences[#occurrences + 1] = entry
    node[#node + 1] = entry
  end
end

---Collect contributions and boundaries for the requested projection.
---@param row table
---@param map table
---@param line integer
---@param offset integer
---@param wanted? string
local function collect(row, map, line, offset, wanted)
  local active = map.active
  if row.offers then
    for _, item in ipairs(row.offers) do
      for _, language in ipairs(item.targets) do
        if not wanted or language == wanted then
          contribute(map, language, item, line, offset)
        end
      end
    end
  end
  for i = 1, row.count do
    if row[i] then
      for _, span in ipairs(row[i]) do
        -- A lookup-only fragment contributes no declarations or nested names.
        if not span.lookup_only then
          if span.inner then
            active[span.inner.base] = true
            collect(span.inner, map, line, offset + span.first - 1, wanted)
          elseif span.language then
            active[span.language] = true
          end
        end
      end
    end
  end
end

---Attach the host's structural contributions to a guest symbol list.
---@param language? string
---@param tags slp.tag[]
function Embedding:append(language, tags)
  if not self.offers[language] then return end
  for _, tag in pairs(self.offers[language]) do
    tags[#tags + 1] = tag
  end
end

---Disk scans only need one language. Reuse the source array, retaining
---just the state of the preceding line and no per-line region records.
---@param language string
---@param checkpoint? function
function Embedding:extract(language, checkpoint)
  local incoming
  for n, text in ipairs(self.source) do
    if n % 64 == 0 and checkpoint and checkpoint() == false then
      error("cancelled", 0)
    end
    local row = scan_row(self, text, n, incoming)
    collect(row, self, n, 0, language)
    self.source[n] = render(row, language)
    incoming = row.outgoing
  end
  if self.active[language] then return self.source end
end

---Caret queries only need the region boundaries. Rebuilding all host
---contributions on every keystroke can cost more than scanning the edit.
---Borrow the prefix of the last published map without copying a whole
---array on the input path. A callback can inspect up to 128 rows ahead.
---@param prefix integer
function Embedding:resume(prefix)
  self.prefix = math.max(0, prefix - 128)
  self.through = self.prefix
end

---Read a cached row, accounting for any reused suffix after an edit.
---@param map table
---@param line integer
local function row_at(map, line)
  if map.prefix and line <= map.prefix then return map.cache[line] end
  return map.rows[line]
end

---Advance the region parser to the requested line with cooperative
---checkpoints.
---@param map table
---@param last integer
---@param checkpoint? function
local function parse(map, last, checkpoint)
  local rows, cache, lines = map.rows, map.cache, map.source
  local previous = row_at(map, map.through)
  local incoming = previous and previous.outgoing
  for n = map.through + 1, math.min(last, #lines) do
    local text = lines[n]
    local row = cache and cache[n]
    if
      not row
      or row.lookahead
      or row.incoming ~= incoming
      or row.text ~= text
    then
      row = scan_row(map, text, n, incoming)
    end
    rows[n], incoming, map.through = row, row.outgoing, n
    if checkpoint and n % 64 == 0 and checkpoint() == false then
      return false
    end
  end
  return true
end

---Marker-only hosts can splice an edit that doesn't touch guest code.
---Both ends must be outside multiline strings, comments and guest regions.
---@param previous table
---@param range table
---@param last integer
---@param checkpoint? function
function Embedding:plain(previous, range, last, checkpoint)
  if
    self.prefix == nil
    or self.cache ~= previous.rows
    or self.base ~= self.host
    or #self.layers ~= 1
    or self.layers[1].scan
    or self.layers[1].nested
    or self.layers[1].base
  then
    return false
  end
  local first = range.first
  if
    previous.rows[first].incoming or last > 0 and previous.rows[last].outgoing
  then
    return false
  end
  parse(self, range.last, checkpoint)
  if range.last > 0 and row_at(self, range.last).outgoing then return false end
  for i = first, last do
    if previous.rows[i][1] then return false end
  end
  for i = first, range.last do
    if row_at(self, i)[1] then return false end
  end
  return true
end

---Reuse the unchanged rows of a previous map after a verified incremental
---edit.
---@param previous table
---@param range table
function Embedding:commit(previous, range)
  local rows = previous.rows
  for i = math.max(self.prefix + 1, range.first), range.last do
    rows[i] = self.rows[i]
  end
  self.rows, self.cache, self.prefix = rows, nil, nil
  self.active = previous.active
  self.through, self.collected = #self.source, #self.source
end

---Ensure that the region map covers the requested line.
---@param last integer
---@param checkpoint? function
function Embedding:ensure(last, checkpoint)
  if not parse(self, last, checkpoint) then return end
  if self.prefix then
    for n = 1, self.prefix do
      self.rows[n] = self.cache[n]
      if checkpoint and n % 1024 == 0 and checkpoint() == false then return end
    end
    self.prefix = nil
  end
  if self.through == #self.source then self.cache = nil end
  for n = self.collected + 1, math.min(last, self.through) do
    local row = self.rows[n]
    collect(row, self, n, 0)
    -- Only live outlines need these ranges. Rebuild positions from the
    -- current line numbers without modifying cached scanner state.
    if row.block ~= self.open_block then
      if self.open_block then
        local block = self.blocks[#self.blocks]
        block.last, block.stop = n, #row.text + 1
        block.body_last = n - 1
      end
      self.open_block = row.block
      if row.block then
        self.blocks = self.blocks or {}
        self.blocks[#self.blocks + 1] = {
          name = row.block.name,
          kind = row.block.kind,
          guest = row.block.guest,
          line = n,
          col = row.block.col,
          last = #self.source,
          stop = #self.source[#self.source] + 1,
        }
      end
    end
    self.collected = n
    if checkpoint and n % 64 == 0 and checkpoint() == false then return end
  end
end

---Find the innermost span containing a byte column in a parsed row.
---@param row table
---@param col integer
local function at(row, col)
  for i = 1, row.count do
    if row[i] then
      for _, span in ipairs(row[i]) do
        if col < span.first then break end
        if
          col < span.stop
          or col == span.stop and not span.hidden and not span.exclusive
        then
          if span.inner then return at(span.inner, col - span.first + 1) end
          return span.language or row.base, span.region
        end
      end
    end
  end
  return row.base
end

---Determine which language and region own a cursor position.
---@param line integer
---@param col integer
---@param checkpoint? function
function Embedding:at(line, col, checkpoint)
  parse(self, line, checkpoint)
  local row = row_at(self, line)
  if row then return at(row, col) end
  return self.base
end

---Produce source lines for one language with other regions masked.
---@param language string
---@param checkpoint? function
function Embedding:project(language, checkpoint)
  self:ensure(#self.source, checkpoint)
  if not self.active[language] then return end
  local lines = {}
  for n, row in ipairs(self.rows) do
    lines[n] = render(row, language)
    if checkpoint and n % 128 == 0 then checkpoint() end
  end
  return lines
end

---Large buffers use only indexed line reads during a query. Materialize
---short ones for the synchronous local-binding refresh in Locals.current.
---@param language string
---@param region? table
function Embedding:window(language, region)
  if #self.source <= 350 then
    parse(self, #self.source)
    local lines = {}
    for n = 1, #self.source do
      lines[n] = render(row_at(self, n), language, true, region)
    end
    return lines
  end
  return setmetatable({}, {
    ---Project only the rows the consumer requests.
    ---@param lines string[]
    ---@param n integer
    __index = function(lines, n)
      parse(self, n)
      local row = row_at(self, n)
      if row then
        local text = render(row, language, true, region)
        lines[n] = text
        return text
      end
    end,
  })
end

return Embedding
