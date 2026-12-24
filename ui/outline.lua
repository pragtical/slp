---Maintain the searchable document outline in a floating view or a docked
---panel.

local core = require "core"
local command = require "core.command"
local config = require "core.config"
local keymap = require "core.keymap"
local style = require "core.style"
local Icons = require "plugins.slp.ui.icons"
local DocView = require "core.docview"
local utf8 = require "utf8extra"
local SelectBox = require "widget.selectbox"
local Widget = require "widget"
local TreeList = require "widget.treelist"
local TextBox = require "widget.textbox"
local Access = require "plugins.slp.analysis.access"
local Index = require "plugins.slp.index.symbols"

local Outline = Widget:extend()

---Show one row per declaration while the index retains each searchable
---identifier at its own source position.
---@param tags slp.tag[]
---@param locals? slp.tag[]
function Outline.symbols(tags, locals)
  local rows
  for i, tag in ipairs(tags) do
    if tag.outline ~= nil and not rows then
      rows = {}
      for j = 1, i - 1 do
        rows[j] = tags[j]
      end
    end
    if rows and tag.outline ~= false then
      local row = tag.outline
      if row then
        row = setmetatable(
          { name = row.name, line = row.line, col = row.col, kind = row.kind },
          { __index = tag }
        )
      end
      rows[#rows + 1] = row or tag
    end
  end
  -- File locals are private to this document. Merge the two source-ordered
  -- lists here so neither workspace lookup nor the stored tag list changes.
  local public = rows or tags
  local merged, next_row = nil, 1
  for _, tag in ipairs(locals or {}) do
    if tag.kind == "local" and not tag.scope and not tag.last then
      merged = merged or {}
      while public[next_row] do
        local row = public[next_row]
        if
          row.line > tag.line or row.line == tag.line and row.col > tag.col
        then
          break
        end
        merged[#merged + 1] = row
        next_row = next_row + 1
      end
      merged[#merged + 1] = tag
    end
  end
  if not merged then return public end
  for i = next_row, #public do
    merged[#merged + 1] = public[i]
  end
  return merged
end

-- Formatting details normalizes paths and resolves type spellings. Only
-- the hovered row needs that work, even in a tree with thousands of rows.
local item_mt = {}

---Read an item from the combined symbol and local lists on demand.
---@param key string
function item_mt:__index(key)
  if key ~= "tooltip" then return end
  local tag = self.data
  if self.detail_line == tag.line and self.detail then return self.detail end
  local detail = Index.detail(tag)
  if tag.outline or tag.indexed then detail = self.label .. " · " .. detail end
  self.detail, self.detail_line = detail, tag.line
  return detail
end

---Some parsers (notably Lua) emit scopes that don't have their own tags.
---Group these under a synthetic row and keep real overloads as separate rows.
---@param tags slp.tag[]
---@param locals? slp.tag[]
---@param limit? integer
---@param checkpoint? function
function Outline.items(tags, locals, limit, checkpoint)
  local roots, scopes, parents = {}, {}, {}
  for _, tag in ipairs(Outline.symbols(tags, locals)) do
    if checkpoint then checkpoint() end
    -- Projected source can have blank lines through EOF. A symbol in an
    -- example must stop selecting at the end of that example.
    if limit and (not tag.last or tag.last > limit) then
      tag = setmetatable({ last = limit, stop = math.huge }, { __index = tag })
    end
    local items, path = roots, ""
    local scope = tag.outline_scope
      or tag.extra and tag.extra.outline_scope
      or tag.scope
    if tag.depth then
      local parent = parents[tag.depth]
      if parent then
        parent.childs = parent.childs or {}
        items = parent.childs
      end
    elseif scope then
      local parent
      for name in scope:gmatch("[^.:/]+") do
        path = path .. "." .. name
        parent = scopes[path]
        if not parent then
          parent = {
            name = name,
            label = name,
            kind = "scope",
            expanded = true,
            -- Keep the live tag so line shifts also move this group.
            first_use = tag,
          }
          items[#items + 1] = parent
          scopes[path] = parent
        end
        parent.childs = parent.childs or {}
        items = parent.childs
      end
      -- SLP only identifies the kind of the immediate parent.
      if parent and parent.kind == "scope" then
        parent.kind = Index.scope_kind(tag)
      end
    end
    path = path .. "." .. tag.name
    local item = not tag.depth and scopes[path]
    if
      not item
      or item.data
      or tag.kind == "local" and item.first_use.line < tag.line
    then
      item = { name = tag.name, expanded = true }
      items[#items + 1] = item
      if tag.depth then
        parents[tag.depth + 1] = item
      else
        scopes[path] = item
      end
    end
    item.data = tag
    item.label = tag.name .. (tag.signature or "")
    if tag.typeref then
      item.label = item.label
        .. " · "
        .. Access.type_name(tag.language, tag.typeref)
    end
    setmetatable(item, item_mt)
  end
  return roots
end

---Build independent trees first, so a guest scope cannot capture a
---same-named element. Merge only their roots into enclosing host ranges.
---@param item table
local function position(item)
  local tag = item.data
  if not tag and item.childs then return position(item.childs[1]) end
  return tag.line, tag.col or 1
end

---Order two outline items by source location.
---@param a table
---@param b table
local function before(a, b)
  local line, col = position(a)
  local other, start = position(b)
  return line < other or line == other and col < start
end

---Keep repeated examples independent, even when both define members of
---the same scope. A scanner can emit a container after its children, so
---use source positions rather than assuming declarations arrive in order.
---@param blocks table
---@param line integer
local function enclosing(blocks, line)
  local lo, hi = 1, #blocks
  while lo <= hi do
    local mid = math.floor((lo + hi) / 2)
    local block = blocks[mid]
    if line < block.line then
      hi = mid - 1
    elseif line > block.last then
      lo = mid + 1
    else
      return block
    end
  end
end

---Group embedded symbols under the blocks that supplied them.
---@param file slp.file
---@param roots table
---@param checkpoint? function
local function group_blocks(file, roots, checkpoint)
  local outside, groups = {}, {}
  for _, block in ipairs(file.blocks) do
    groups[block] = { base = block.guest, limit = block.body_last, parts = {} }
  end
  for language, part in pairs(file.parts) do
    if language ~= file.base then
      for _, key in ipairs { "tags", "locals" } do
        for _, tag in ipairs(part[key] or {}) do
          local block = enclosing(file.blocks, tag.line)
          local parts = block and groups[block].parts or outside
          local section = parts[language]
          if not section then
            section = { tags = {}, locals = {} }
            parts[language] = section
          end
          local list = section[key]
          list[#list + 1] = tag
        end
      end
    end
  end
  for _, block in ipairs(file.blocks) do
    local tag = setmetatable({
      language = file.base,
      path = file.parts[file.base].path,
    }, { __index = block })
    local children = Outline.document_items(groups[block], checkpoint)
    roots[#roots + 1] = {
      name = block.name,
      label = block.name,
      tooltip = Index.detail(tag),
      data = tag,
      expanded = true,
      childs = #children > 0 and children or nil,
    }
  end
  return outside
end

---Build the document's root items without changing the scanner's ordering.
---@param file slp.file
---@param checkpoint? function
function Outline.document_items(file, checkpoint)
  if not file.parts then
    local tags = file.tags
    return Outline.items(tags, file.locals, nil, checkpoint),
      tags[1] and tags[1].depth
  end
  local roots, host = {}, file.parts[file.base]
  local parts = file.blocks and group_blocks(file, roots, checkpoint)
    or file.parts
  for language, part in pairs(parts) do
    if language ~= file.base then
      for _, item in
        ipairs(Outline.items(part.tags, part.locals, file.limit, checkpoint))
      do
        roots[#roots + 1] = item
      end
    end
  end
  table.sort(roots, before)
  if not host then return roots, true end
  local current = 1
  ---Merge projected symbols beneath their owning outline items.
  ---@param items table
  ---@param parent? table
  local function merge(items, parent)
    local merged = {}
    ---Insert pending groups before the next source position.
    ---@param until_item? table
    local function insert(until_item)
      while
        roots[current]
        and (not until_item or before(roots[current], until_item))
      do
        local line, col = position(roots[current])
        if
          parent
          and (
            line > parent.last
            or line == parent.last and col >= (parent.stop or math.huge)
          )
        then
          break
        end
        merged[#merged + 1] = roots[current]
        current = current + 1
      end
    end
    for _, item in ipairs(items) do
      insert(item)
      merged[#merged + 1] = item
      if item.data and item.data.depth and item.data.last then
        local children = merge(item.childs or {}, item.data)
        if #children > 0 then item.childs = children end
      end
    end
    insert()
    return merged
  end
  return merge(Outline.items(host.tags, host.locals, file.limit, checkpoint)),
    true
end

---Record source order before sorting. The occurrence number distinguishes
---repeated names under one parent, even after a preceding line is inserted.
---@param items table
---@param kinds table
---@param state? table
---@param parent? string
---@param checkpoint? function
local function prepare(items, kinds, state, parent, checkpoint)
  local counts = {}
  for i, item in ipairs(items) do
    if checkpoint then checkpoint() end
    item.order = i
    item.kind = item.data and item.data.kind or item.kind
    kinds[item.kind] = (kinds[item.kind] or 0) + 1
    local key = item.kind .. ":" .. item.name
    counts[key] = (counts[key] or 0) + 1
    item.id = parent .. "\0" .. key .. "\0" .. counts[key]
    if state and state.collapsed[item.id] then item.expanded = false end
    if item.childs then
      prepare(item.childs, kinds, state, item.id, checkpoint)
    end
  end
end

---Compare labels for alphabetical sorting.
---@param a table
---@param b table
local function by_name(a, b)
  if a.folded ~= b.folded then return a.folded < b.folded end
  return a.order < b.order
end

---Order filtered matches by score and break ties consistently.
---@param a table
---@param b table
local function by_score(a, b)
  if a.score ~= b.score then return a.score > b.score end
  return a.order < b.order
end

---Compare tree items in document order.
---@param a table
---@param b table
local function by_position(a, b) return a.order < b.order end

---Rank a branch by its best matching descendant. Keep filtering separate
---from sorting so context rows and their children never move apart.
---@param items table
---@param mode string
---@param text string
---@param kind? string
local function order_items(items, mode, text, kind)
  local best = -math.huge
  for _, item in ipairs(items) do
    local value
    if not kind or kind == item.kind then
      if text == "" then
        value = 0
      else
        value = system.fuzzy_match(item.label, text)
          or item.kind and system.fuzzy_match(item.kind, text)
        if not value and item.data and item.data.scope then
          value = system.fuzzy_match(Index.label(item.data), text)
        end
      end
    end
    item.matched = value ~= nil
    item.score = value or -math.huge
    if item.childs then
      local child = order_items(item.childs, mode, text, kind)
      item.score = math.max(item.score, child)
    end
    if mode == "name" and not item.folded then
      item.folded = utf8.lower(item.name)
    end
    best = math.max(best, item.score)
  end
  if mode == "name" then
    table.sort(items, by_name)
  elseif mode == "fuzzy" and text ~= "" then
    table.sort(items, by_score)
  elseif items.sorted then
    table.sort(items, by_position)
  end
  items.sorted = mode == "name" or mode == "fuzzy" and text ~= ""
  return best
end

---Save filter, expansion and selection state for the active document.
function Outline:remember()
  if not self.document or not self.file or self.build then return end
  local tree = self.tree
  local collapsed = {}
  ---Gather the outline kinds available to the filter.
  ---@param items table
  local function collect(items)
    for _, item in ipairs(items) do
      if item.childs then
        local open = item.expanded
        if item.expanded_original_stored then open = item.expanded_original end
        if not open then collapsed[item.id] = true end
        collect(item.childs)
      end
    end
  end
  collect(tree.items)
  self.states[self.document] = {
    text = self.filter:get_text(),
    kind = self.kinds:get_selected_data(),
    collapsed = collapsed,
    floating = self.floating,
    selected = tree.selected_item and tree.selected_item.id,
    scroll_x = tree.scroll.to.x,
    scroll_y = tree.scroll.to.y,
    line = self.line,
    col = self.col,
  }
end

---Build off-screen. Each refresh resumes at most one slice. Switching
---documents or replacing the file drops the unfinished tree.
---@param file slp.file
---@param state table
local function build_tree(file, state)
  local kinds, count = {}, 0
  local deadline = system.get_time() + 0.002
  ---Yield during long outline builds and check for cancellation.
  local function checkpoint()
    count = count + 1
    if count % 128 == 0 and system.get_time() >= deadline then
      coroutine.yield()
      deadline = system.get_time() + 0.002
    end
  end
  local items, structured = Outline.document_items(file, checkpoint)
  prepare(items, kinds, state, "", checkpoint)
  return items, kinds, structured
end

---Populate the kind selector and preserve a still-valid choice.
---@param box table
---@param kinds table
---@param active? string
local function set_kinds(box, kinds, active)
  local names = {}
  for kind in pairs(kinds) do
    names[#names + 1] = kind
  end
  table.sort(names)
  box.list:clear()
  box:set_label("Symbol kind")
  box:add_option("All kinds")
  local selected = 1
  for i, kind in ipairs(names) do
    box:add_option(kind:gsub("^%l", string.upper), kind)
    if active == kind then selected = i + 1 end
  end
  box:set_selected(selected)
end

---Restore saved state against the current set of items and kinds.
---@param state table
---@param items table
---@param kinds table
function Outline:restore(state, items, kinds)
  local tree = self.tree
  self.syncing = true
  tree:clear()
  tree.items = items
  self.kind_counts = kinds
  set_kinds(self.kinds, kinds, state and state.kind)
  self.syncing = false
  self:apply_filter(self.filter:get_text())
  if #tree.items == 0 then
    tree.items = {
      { name = "", label = self.phase and self.phase .. "…" or "No symbols" },
    }
  elseif
    state
    and state.floating == self.floating
    and state.text == self.filter:get_text()
  then
    tree.scroll.to.x, tree.scroll.x = state.scroll_x, state.scroll_x
    tree.scroll.to.y, tree.scroll.y = state.scroll_y, state.scroll_y
    if state.selected then
      for item in tree:each_item() do
        if item.id == state.selected then
          tree:set_selection(item)
          self.line, self.col = state.line, state.col
        end
      end
    end
  end
end

---Check whether a symbol can be displayed as a simple top-level row.
---@param tag slp.tag
local function simple_root(tag)
  return not (
    tag.scope
    or tag.depth
    or tag.outline ~= nil
    or tag.outline_scope
    or tag.extra and tag.extra.outline_scope
  )
end

---A single new, removed or renamed root need not rebuild thousands of
---rows. Keep the full builder for grouping, collisions and sorted views.
---@param self table
---@param file? slp.file
local function update_root(self, file)
  local old = self.file
  if
    not old
    or not file
    or self.build
    or old.blocks
    or file.blocks
    or self.order ~= "document"
    or self.order ~= self.workspace.options.symbols_order
    or self.filter:get_text() ~= ""
    or self.kinds:get_selected_data()
  then
    return
  end
  local previous = old.parts and old.parts[old.base] or old
  local current = file.parts and file.parts[file.base] or file
  local first, tail = Index.changed_range(previous, current)
  if not first then return end
  local before, after = #previous.tags - tail, #current.tags - tail
  if before > first or after > first then return end
  local removed = before == first and previous.tags[first]
  local added = after == first and current.tags[first]
  local tree, kinds = self.tree, self.kind_counts
  local items = tree.items
  if
    not removed and not added
    or removed and not simple_root(removed)
    or added and not simple_root(added)
    or #items == 1 and (not items[1].data or not added)
  then
    return
  end
  local at, insert
  for i, item in ipairs(items) do
    if removed and item.data == removed then
      if item.childs then return end
      at = i
    else
      if
        removed and item.name == removed.name
        or added and item.name == added.name
      then
        return
      end
      if added and not insert then
        local line = item.first_use and item.first_use.line or position(item)
        if line == added.line then return end
        if line > added.line then insert = i end
      end
    end
  end
  if removed and not at then return end
  local changed = added and not kinds[added.kind]
  if removed then
    local row = table.remove(items, at)
    if tree.hovered_item == row then tree.hovered_item = nil end
    if tree.selected_item == row then tree.selected_item = nil end
    if insert and insert > at then insert = insert - 1 end
    kinds[removed.kind] = kinds[removed.kind] - 1
    if kinds[removed.kind] == 0 then
      kinds[removed.kind] = nil
      changed = true
    end
  end
  if added then
    local rows = Outline.items({ added })
    prepare(rows, kinds, nil, "")
    insert = insert or #items + 1
    table.insert(items, insert, rows[1])
  end
  for i = math.min(at or math.huge, insert or math.huge), #items do
    items[i].order = i
  end
  if changed then
    self.syncing = true
    set_kinds(self.kinds, kinds)
    self.syncing = false
  end
  self.file, self.line = file, nil
  return true
end

---Check whether keyboard input belongs to the outline or one of its controls.
function Outline:focused()
  local view = core.active_view
  return view == self
    or view == self.tree
    or view == self.filter.textview
    or view == self.kinds
    or view == self.kinds.list
    or view == self.kinds.list_container
end

---Move through the available choices in the requested direction.
---@param step integer
function Outline:cycle(step)
  local controls = { self.tree, self.filter, self.kinds }
  local view = core.active_view
  local pos = view == self.tree and 1 or view == self.filter.textview and 2 or 3
  if self.kinds.list_container:is_visible() then
    self.kinds.list_container:hide()
  end
  self:swap_active_child(controls[(pos - 1 + step) % #controls + 1])
end

---From the filter, cycle through jump targets in their displayed order.
---Parent rows kept only for context are still reachable from the tree.
---@param tree table
---@param step integer
local function matching_row(tree, step)
  local first, first_y, previous, previous_y
  for item, _, y in tree:each_item() do
    if item.data and item.matched ~= false then
      if step == 0 or step > 0 and previous == tree.selected_item then
        return item, y
      end
      if step < 0 and item == tree.selected_item and previous then
        return previous, previous_y
      end
      if not first then
        first, first_y = item, y
      end
      previous, previous_y = item, y
    end
  end
  if step < 0 then return previous, previous_y end
  return first, first_y
end

---Select the next visible match while the filter retains focus.
---@param step integer
function Outline:move_match(step)
  local tree = self.tree
  local item, y = matching_row(tree, step)
  tree:set_selection(item)
  if item then
    local top = y - tree.position.y
    local bottom = top + tree:get_item_height()
    local offset = math.min(0, top) + math.max(0, bottom - tree.size.y)
    tree.scroll.y = math.max(0, tree.scroll.y + offset)
    tree.scroll.to.y = tree.scroll.y
  end
  core.redraw = true
end

---Doc:set_selection replaces the selection array. Keep the original array
---intact, including secondary carets, and never overwrite a later edit or
---a new selection made outside the tree.
function Outline:cancel_preview()
  local saved = self.preview
  if not saved then return end
  self.preview = nil
  local doc, scroll = saved.view.doc, saved.view.scroll
  if
    doc.selections ~= saved.highlight or doc:get_change_id() ~= saved.change
  then
    return
  end
  doc.selections, doc.last_selection = saved.selections, saved.last
  scroll.x, scroll.y = saved.x, saved.y
  scroll.to.x, scroll.to.y = saved.to_x, saved.to_y
  core.redraw = true
end

---Preview the selected symbol in its document without transferring keyboard
---focus.
function Outline:preview_selected()
  self:cancel_preview()
  local item, view = self.tree.selected_item, self.source
  local tag = item and item.data
  if not tag or not view or view.doc ~= self.document then return end
  local doc, scroll = view.doc, view.scroll
  local line, col = self.navigation.position(doc, tag)
  local text = doc.lines[line]
  local stop = text:sub(col, col + #tag.name - 1) == tag.name
      and col + #tag.name
    or text:match("^[%w_\128-\255]+()", col)
    or col
  self.preview = {
    view = view,
    change = doc:get_change_id(),
    selections = doc.selections,
    last = doc.last_selection,
    x = scroll.x,
    y = scroll.y,
    to_x = scroll.to.x,
    to_y = scroll.to.y,
  }
  view:ensure_line_visible(line)
  doc:set_selection(line, col, line, stop)
  self.preview.highlight = doc.selections
  view:scroll_to_make_visible(line, col, true)
  if self.floating then
    -- Leave context above the symbol without centering it behind the tree.
    local _, y = view:get_line_screen_position(line, col)
    local height = view:get_line_height()
    local room = self.position.y - self.border.width - view.position.y
    if y + height > view.position.y + room then
      local top = math.max(0, math.min(2 * height, (room - height) / 2))
      scroll.to.y = scroll.y + y - view.position.y - top
      view:clamp_scroll_position()
      scroll.y = scroll.to.y
    end
  end
  core.redraw = true
end

---Create the tree, filter field and kind selector and bind their events.
---@param workspace slp.workspace
---@param navigation slp.navigation
function Outline:new(workspace, navigation)
  Outline.super.new(self, nil, false)
  self.navigation = navigation
  self.workspace, self.name = workspace, "SLP Symbols"
  self.panel_width = 260 * SCALE
  self.filter =
    TextBox(self, "", "Filter symbols or kinds", { clearable = true })
  self.kinds = SelectBox(self, "Symbol kind")
  self.states = setmetatable({}, { __mode = "k" })
  ---Reapply the selected kind to the current document.
  self.kinds.on_change = function() self:apply_filter(self.filter:get_text()) end
  self.tree = TreeList(self)
  self.tree.border.width = 0
  ---Filter the visible symbols as the search text changes.
  ---@param text string
  self.filter.on_change = function(_, text) self:apply_filter(text) end
  ---@param tree table
  ---@param item table
  ---@param button string
  self.tree.on_item_click = function(tree, item, button)
    if button ~= "left" then return end
    if not item.data then
      tree:toggle_expand(nil, item)
      return
    end
    self:unfocus()
    navigation:jump(item.data)
  end
  ---@param item table
  ---@param active boolean
  ---@param hovered boolean
  self.tree.get_item_icon = function(_, item, active, hovered)
    return Icons.tree(item.data or item, active or hovered)
  end
  self:set_docked(workspace.options.show_symbols)
  command.add(function() return self:focused() end, {
    ---Return keyboard focus to the editor.
    ["slp-tree:unfocus"] = function() self:unfocus() end,
    ---Move focus to the next control in the outline.
    ["slp-tree:cycle-focus"] = function() self:cycle(1) end,
    ---Move focus to the preceding control.
    ["slp-tree:cycle-back"] = function() self:cycle(-1) end,
  })
  ---Move the highlight and preview the target without taking filter focus.
  ---@param step integer
  local function move(step)
    if core.active_view == self.tree then
      self.tree:move_selection(step)
    else
      self:move_match(step)
    end
    self:preview_selected()
  end
  command.add(
    function()
      return core.active_view == self.filter.textview
        or core.active_view == self.tree
    end,
    {
      ---Preview the next matching symbol.
      ["slp-tree:next"] = function() move(1) end,
      ---Preview the previous matching symbol.
      ["slp-tree:previous"] = function() move(-1) end,
    }
  )
  command.add(function() return core.active_view == self.filter.textview end, {
    ---Confirm the keyboard selection and return focus to the editor.
    ["slp-tree:select"] = function()
      local item = self.tree.selected_item
      if item and item.data then self.tree:on_item_click(item, "left") end
    end,
  })
  keymap.add {
    ["escape"] = "slp-tree:unfocus",
    ["tab"] = "slp-tree:cycle-focus",
    ["shift+tab"] = "slp-tree:cycle-back",
    ["down"] = "slp-tree:next",
    ["up"] = "slp-tree:previous",
    ["return"] = "slp-tree:select",
    ["keypad enter"] = "slp-tree:select",
  }
end

---Apply the text and kind filters to the current tree.
---@param text string
function Outline:apply_filter(text)
  if self.syncing then return end
  self:cancel_preview()
  local kind = self.kinds:get_selected_data()
  self.order = self.workspace.options.symbols_order
  order_items(self.tree.items, self.order, text, kind)
  self.tree:filter(
    (kind or text ~= "") and function(_, item) return item.matched end or nil
  )
  self.tree.scroll.to.x, self.tree.scroll.x = 0, 0
  self.tree.scroll.to.y, self.tree.scroll.y = 0, 0
  if
    self.floating
    or text ~= ""
    or kind
    or core.active_view == self.filter.textview
  then
    self:move_match(0)
  end
  self.line = nil
  core.redraw = true
end

---Release focus from outline controls.
function Outline:unfocus()
  self:cancel_preview()
  if self.floating then return self:hide() end
  if not self:focused() then return end
  if self.kinds.list_container:is_visible() then
    self.kinds.list_container:hide()
  end
  self:swap_active_child()
  if
    self.source and core.root_view.root_node:get_node_for_view(self.source)
  then
    core.set_active_view(self.source)
  end
end

---Clear the displayed rows when the active document becomes unavailable.
function Outline:reset()
  self:cancel_preview()
  self:remember()
  self.tree:clear()
  self.source, self.document, self.file, self.build = nil, nil, nil, nil
  self.phase, self.line, self.col = nil, nil, nil
end

---The editor can also dismiss an owned floating view when its document closes.
---@param visible boolean
function Outline:on_floating_visibility_changed(visible)
  Outline.super.on_floating_visibility_changed(self, visible)
  if not visible then
    self.floating_options.owner = nil
    self.floating_previous_focus, self.prev_view = nil, nil
    self:swap_active_child()
    self:reset()
  end
end

---Dismiss the outline and preserve the document's view state.
function Outline:hide()
  if not self.floating then
    self:unfocus()
    self:reset()
  end
  Outline.super.hide(self)
  core.redraw = true
end

---Switch between docked and floating presentation.
---@param docked boolean
function Outline:set_docked(docked)
  local root = core.root_view
  local node = root.root_node:get_node_for_view(self)
  if docked then
    if self.floating then self:hide() end
    self.defer_draw = false
    self:set_floating(false)
    self.border.width = 0
    if not node then
      root:get_active_node_default():split("right", self, { x = true }, true)
    end
    self:show()
    self:set_size(self.panel_width)
  elseif not self.floating then
    if node then
      self:hide()
      local active = core.active_view
      node:remove_view(root.root_node, self)
      core.set_active_view(active)
    end
    self.defer_draw = true
    self.border.width = style.divider_size
    self:set_floating(true, {
      dismiss_on_escape = true,
      dismiss_on_outside_click = true,
      dismiss_on_owner_click = true,
      consume_outside_click = false,
    })
  end
  core.redraw = true
end

---Update the floating panel's size and position within the editor.
function Outline:update_floating()
  local root = core.root_view
  -- Match CommandView's width and row count. Keep the size stable as the
  -- user filters so the search box stays in one place.
  local rows = config.max_visible_commands * self.tree:get_item_height()
  local controls = self.filter:get_height() + self.kinds:get_height()
  local width = math.min(800 * SCALE, root.size.x - 2 * style.padding.x)
  local height = math.min(
    rows + controls + 2 * (style.padding.y + self.border.width),
    root.size.y - 2 * style.padding.y
  )
  local w, h = math.max(1, width), math.max(1, height)
  self:set_floating_bounds(
    root.position.x + (root.size.x - w) / 2,
    root.position.y + (root.size.y - h) / 2,
    w,
    h
  )
  Outline.super.update_floating(self)
end

---Show the active document's symbols and focus the requested control.
---@param control? string
function Outline:open(control)
  local view = core.active_view
  if view and view:is(DocView) and not view.doc.binary then
    self.workspace:activate(view.doc)
    if self.floating then
      self.floating_options.owner = view
      self.floating_previous_focus = view
    end
  elseif self.floating then
    return
  end
  self:show()
  if self.floating then
    self.kinds:update_size_position()
    self:update_floating()
  end
  -- Lay out the rows before revealing the selection for the first time.
  self:update()
  if control then
    self:swap_active_child(control)
    if control == self.filter then
      self.filter.textview.doc:set_selection(1, math.huge, 1, 1)
    end
    if not self.tree.selected_item then self:move_match(0) end
  end
  core.redraw = true
end

---Switch the outline between visible and hidden states.
function Outline:toggle()
  if self:is_visible() then return self:hide() end
  self:open(self.floating and self.filter or nil)
end

---Refresh the rows after changes to the active document or its index.
function Outline:refresh()
  if self.preview and not self:focused() then self:cancel_preview() end
  local view = core.active_view
  if view and view:is(DocView) and not view.doc.binary then
    self.source = view
  elseif
    self.source and not core.root_view.root_node:get_node_for_view(self.source)
  then
    self.source = nil
  end
  local doc = self.source and self.source.doc
  local file = doc and self.workspace:document_file(doc)
  -- A jump into a small file can show its cached symbols immediately.
  -- For larger results wait for the live scan instead of loading all
  -- saved rows synchronously to build a short-lived second tree.
  if file and file.reader and file.count > file.reader.max_cached_rows then
    file = nil
  end
  if not file and doc then
    local db = self.workspace.libraries:get(doc)
    file = db and db.index.files[doc.abs_filename]
  end
  local phase
  if not file then
    if self.workspace.scan then
      phase = self.workspace:phase()
    elseif self.workspace.open[doc] then
      phase = "Scanning document"
    end
  end
  if self.file ~= file and self.document == doc and not phase then
    update_root(self, file)
  end
  if self.file ~= file or self.document ~= doc or self.phase ~= phase then
    self:remember()
    -- Restore the filter before a sliced build starts. Keep any edits the
    -- user makes while the document is still being scanned.
    if self.document ~= doc then
      local state = self.states[doc]
      self.syncing = true
      self.filter:set_text(state and state.text or "")
      self.syncing = false
    end
    self.file, self.document, self.line = file, doc, nil
    self.phase = phase
    if file then
      self.build = coroutine.wrap(build_tree)
      self.tree:clear()
      self.tree.items = { { name = "", label = "Building outline…" } }
    else
      self.build = nil
      self:restore(self.states[doc], {}, {})
    end
  end
  if self.build then
    local items, kinds, structured = self.build(file, self.states[doc])
    if not items then
      core.redraw = true
      return
    end
    self.build, self.structured = nil, structured
    self:restore(self.states[doc], items, kinds)
  elseif self.order ~= self.workspace.options.symbols_order then
    self:apply_filter(self.filter:get_text())
  end
  -- Only the sidebar follows the editor caret. The floating tree starts
  -- at the first match, even before focus moves into the filter.
  if self.floating or not file or view ~= self.source then return end
  local line, col = doc:get_selection()
  local structured = self.structured
  if line == self.line and (not structured or col == self.col) then return end
  self.line, self.col = line, col
  local current, top, priority
  for item, _, y in self.tree:each_item() do
    local tag = item.data
    if
      tag
      and tag.line <= line
      and (not structured or tag.line < line or tag.col <= col)
      and (not tag.last or tag.last >= line)
      and (not tag.depth or tag.last ~= line or col < tag.stop)
    then
      local start = structured and tag.col or 0
      if
        not current
        or tag.line > current.data.line
        or tag.line == current.data.line and start >= priority
      then
        current, top, priority = item, y, start
      end
    end
  end
  if not current or not current.matched then
    if self.filter:get_text() ~= "" or self.kinds:get_selected_data() then
      return
    end
  end
  self.tree:set_selection(current, top)
end

---Apply a requested panel size along the given axis.
---@param axis string
---@param value number
function Outline:set_target_size(axis, value)
  if not Outline.super.set_target_size(self, axis, value) then return false end
  if axis == "x" then self.panel_width = value end
  return true
end

---Keep the outline synchronized with document changes, selection and focus.
function Outline:update()
  if not self:is_visible() then return false end
  -- Opening a file before the first frame can lay out a zero-width root
  -- and overwrite the locked node's size. Keep the requested width.
  if not self.floating and self.size.x ~= self.panel_width then
    self:set_size(self.panel_width)
  end
  local width = self.size.x
  self.filter:set_size(width)
  self.kinds:set_size(width)
  -- The select box computes its font-dependent height on its first update.
  if self.perform_update_size_position then
    self.kinds:update_size_position()
  end
  local filter_height = self.filter:get_height()
  local tree_height =
    math.max(0, self.size.y - filter_height - self.kinds:get_height())
  self.tree:set_position(0, 0)
  self.tree:set_size(width, tree_height)
  self.filter:set_position(0, tree_height)
  self.kinds:set_position(0, tree_height + filter_height)
  if not Outline.super.update(self) then return false end
  self:refresh()
  return true
end

return Outline
