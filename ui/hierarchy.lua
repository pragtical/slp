---Display incoming and outgoing calls with lazy expansion of each branch.

local core = require "core"
local style = require "core.style"
local Widget = require "widget"
local Label = require "widget.label"
local TreeList = require "widget.treelist"
local Calls = require "plugins.slp.navigation.calls"
local References = require "plugins.slp.navigation.references"
local Icons = require "plugins.slp.ui.icons"
local Index = require "plugins.slp.index.symbols"

local Hierarchy = Widget:extend()

---Create a non-navigable row for a status message.
---@param label string
local function note(label) return { name = label, label = label } end

---Create a branch with its target, direction and ancestry for cycle detection.
---@param target slp.tag
---@param direction string
---@param ancestor? table
local function branch(target, direction, ancestor)
  local title = direction == "incoming" and "Incoming calls" or "Outgoing calls"
  return {
    name = title,
    label = title,
    direction = direction,
    target = target,
    ancestor = ancestor,
    childs = { note("Loading…") },
  }
end

---Build a child row for a grouped set of call sites.
---@param parent table
---@param group table
local function member(parent, group)
  local tag = group.tag
  local name = tag and Index.label(tag) or "Top level"
  local site = group.sites[1]
  local row = {
    name = name,
    data = tag or site,
    childs = {},
    label = name .. "  ·  " .. #group.sites .. "×  ·  " .. Index.location(
      tag or site
    ),
    tooltip = tag and Index.detail(tag) or site.text,
  }
  for _, call in ipairs(group.sites) do
    row.childs[#row.childs + 1] = {
      name = call.name,
      label = Index.location(call) .. ":" .. call.col .. "   " .. call.text,
      data = call,
      tooltip = call.text,
    }
  end
  if tag then
    local prior = parent
    while prior do
      if References.same(prior.target, tag) then
        row.label = row.label .. "  ·  recursive"
        return row
      end
      prior = prior.ancestor
    end
    row.childs[#row.childs + 1] = branch(tag, parent.direction, parent)
  end
  return row
end

---Expand a branch on demand and attach the resulting callers or callees.
---@param item table
function Hierarchy:load(item)
  if item.started then return end
  item.started = true
  local workspace = self.navigation.workspace
  ---Check that the request still belongs to this hierarchy view.
  local function current()
    return workspace.roots == self.roots
      and core.root_view.root_node:get_node_for_view(self)
  end
  ---Replace a stale hierarchy branch with a prompt to reopen it.
  local function expired()
    item.childs = { note("Index changed. Reopen Call Hierarchy.") }
    core.redraw = true
  end
  if not current() then return expired() end
  self.pending = self.pending + 1
  core.add_thread(function()
    local deadline = system.get_time() + 0.004
    ---Yield during expansion and recheck the request.
    local function checkpoint()
      if system.get_time() >= deadline then
        coroutine.yield(0)
        if not current() then error(item, 0) end
        deadline = system.get_time() + 0.004
      end
      return true
    end
    ---Collect one level of the call tree.
    local function collect()
      if not current() then return end
      local groups, skipped = Calls.collect(
        workspace,
        self.indexes,
        item.target,
        item.direction,
        checkpoint
      )
      local children = {}
      for _, group in ipairs(groups) do
        checkpoint()
        children[#children + 1] = member(item, group)
      end
      if #groups == 0 then children[1] = note("No resolved project calls") end
      if skipped > 0 then
        children[#children + 1] = note(skipped .. " changed files skipped")
      end
      item.childs = children
      item.label = item.name .. "  ·  " .. #groups
    end
    local ok, err = pcall(collect)
    self.pending = self.pending - 1
    if not current() then return expired() end
    if not ok then
      item.childs = { note("Could not load calls") }
      core.warn("SLP · %s", err)
    end
    core.redraw = true
  end)
end

---Initialize the call hierarchy tree and its navigation callbacks.
---@param navigation slp.navigation
---@param result table
function Hierarchy:new(navigation, result)
  Hierarchy.super.new(self)
  self.defer_draw, self.border.width = false, 0
  self.navigation, self.roots, self.pending = navigation, result.roots, 0
  -- Closing a project releases even large indexes with a hierarchy tab open.
  self.indexes = setmetatable(result.indexes, { __mode = "v" })
  self.target = result.target
  self.name = "Calls · " .. result.target.name
  self.title = Label(
    self,
    Index.label(result.target) .. "   ·   " .. Index.location(result.target)
  )
  self.tree = TreeList(self)
  self.tree.border.width = 0
  self.tree.items =
    { branch(result.target, "incoming"), branch(result.target, "outgoing") }
  ---Highlight the icon under the pointer or keyboard selection.
  ---@param item table
  ---@param active boolean
  ---@param hovered boolean
  self.tree.get_item_icon = function(_, item, active, hovered)
    return Icons.tree(item.data, active or hovered)
  end
  ---Load a branch's calls on its first expansion.
  ---@param tree table
  ---@param value? boolean
  ---@param item? table
  self.tree.toggle_expand = function(tree, value, item)
    item = item or tree.selected_item
    TreeList.toggle_expand(tree, value, item)
    if item and item.expanded and item.direction then self:load(item) end
  end
  ---Expand a direction or jump to the selected call.
  ---@param tree table
  ---@param item table
  ---@param button string
  self.tree.on_item_click = function(tree, item, button)
    if button ~= "left" then return end
    if item.direction then return tree:toggle_expand(nil, item) end
    if item.data then navigation:jump(item.data) end
  end
  self:show()
end

---Open a hierarchy view for the selected declaration.
---@param navigation slp.navigation
---@param result table
function Hierarchy.open(navigation, result)
  local view = Hierarchy(navigation, result)
  core.root_view:get_active_node_default():add_view(view)
  for _, item in ipairs(view.tree.items) do
    view.tree:toggle_expand(true, item)
  end
  view.tree:set_focus(true)
  view.tree:move_selection(1)
end

---Process tree updates and requested branch expansions.
function Hierarchy:update()
  if not Hierarchy.super.update(self) then return end
  self.background_color = style.background
  self.title:set_position(style.padding.x, style.padding.y)
  local top = self.title:get_bottom() + style.padding.y
  self.tree:set_position(0, top)
  self.tree:set_size(self:get_width(), math.max(0, self:get_height() - top))
end

return Hierarchy
