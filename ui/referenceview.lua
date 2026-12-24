---Display confirmed references and let the user select which changes to apply.

local core = require "core"
local style = require "core.style"
local Widget = require "widget"
local Button = require "widget.button"
local Label = require "widget.label"
local SearchReplaceList = require "widget.searchreplacelist"
local Rename = require "plugins.slp.navigation.rename"

local Results = Widget:extend()

---Create the results list for a reference search, call search or rename
---preview.
---@param navigation slp.navigation
---@param result table
function Results:new(navigation, result)
  Results.super.new(self)
  self.navigation, self.result = navigation, result
  local action = result.replacement and "Rename"
    or result.mode == "tagged" and "Calls to"
    or "References to"
  self.name = action .. " " .. result.name
  self.defer_draw, self.border.width = false, 0
  local title = self.name
    .. (result.replacement and " → " .. result.replacement or "")
    .. " · "
    .. result.count
    .. " matches in "
    .. #result.files
    .. " files"
  if result.skipped > 0 then
    title = title .. " · " .. result.skipped .. " files skipped"
  end
  self.title = Label(self, title)
  self.list = SearchReplaceList(self, result.replacement)
  self.list.border.width = 0
  local root = core.root_project()
  if root then self.list.base_dir = root.path end
  for _, file in ipairs(result.files) do
    self.list:add_file(
      file.path,
      file.lines,
      true,
      type(file.path) ~= "string" and "Untitled" or nil
    )
  end
  ---Navigate to a match when a result row is clicked.
  ---@param item table
  self.list.on_item_click = function(_, item)
    if not item.position then return end
    local path = item.parent.file.path
    local line, pos = item.line.line, item.position
    navigation:jump {
      path = path,
      line = line,
      col = pos.col1,
      name = result.name,
    }
    local doc = core.active_view.doc
    if doc and (doc.abs_filename or doc) == path then
      doc:set_selection(line, pos.col2 + 1, line, pos.col1)
    end
  end
  if result.replacement then
    self.apply_button = Button(self, "Apply Rename")
    ---Confirm the previewed edits before applying a rename.
    self.apply_button.on_click = function()
      core.nag_view:show(
        "Apply Rename",
        "Rename the selected references? Open documents will stay unsaved. Closed files will be updated on disk.",
        { { text = "Rename" }, { text = "Cancel", default_no = true } },
        function(option)
          if option.text == "Rename" then self:apply() end
        end
      )
    end
  end
  self:show()
end

---Apply checked rename edits and report success or rollback to the user.
function Results:apply()
  if not self.apply_button then return end
  local count, message =
    Rename.apply(self.navigation.workspace, self.result, self.list)
  if not count then
    core.warn("SLP · %s", message)
    return nil, message
  end
  self:remove_child(self.apply_button)
  self.apply_button, self.list.replacement = nil, nil
  self.title:set_label(
    "Renamed "
      .. self.result.name
      .. " to "
      .. self.result.replacement
      .. " in "
      .. count
      .. " files"
  )
  return count
end

---Update the results list and the availability of the rename action.
function Results:update()
  if not Results.super.update(self) then return end
  self.background_color = style.background
  local x, y = style.padding.x, style.padding.y
  self.title:set_position(x, y)
  local bottom = self.title:get_bottom()
  if self.apply_button then
    self.apply_button:set_position(
      self:get_width() - x - self.apply_button:get_width(),
      y
    )
    bottom = math.max(bottom, self.apply_button:get_bottom())
  end
  self.list:set_position(0, bottom + y)
  self.list:set_size(
    self:get_width(),
    math.max(0, self:get_height() - bottom - y)
  )
end

return Results
