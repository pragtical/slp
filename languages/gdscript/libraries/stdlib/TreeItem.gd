## An internal control for a single item inside `Tree`.
class TreeItem extends Object:

  ## Adds a button with `Texture2D` `button` to the end of the cell at column `column`. The `id` is used to identify the button in the according `Tree.button_clicked` signal and can be different from the buttons index. If not specified, the next available index is used, which may be retrieved by calling `get_button_count` immediately before this method. Optionally, the button can be `disabled` and have a `tooltip_text`. `description` is used as the button description for assistive apps.
  func add_button(column: int, button: Texture2D, id: int = -1, disabled: bool = false, tooltip_text: String = "", description: String = "") -> void: pass

  ## Adds a previously unparented `TreeItem` as a direct child of this one. The `child` item must not be a part of any `Tree` or parented to any `TreeItem`. See also `remove_child`.
  func add_child(child: TreeItem) -> void: pass

  ## Calls the `method` on the actual TreeItem and its children recursively. Pass parameters as a comma separated list.
  func call_recursive(method: StringName, ...) -> void: pass

  ## Removes all buttons from all columns of this item.
  func clear_buttons() -> void: pass

  ## Resets the background color for the given column to default.
  func clear_custom_bg_color(column: int) -> void: pass

  ## Resets the color for the given column to default.
  func clear_custom_color(column: int) -> void: pass

  ## Creates an item and adds it as a child.
  func create_child(index: int = -1) -> TreeItem: pass

  ## Deselects the given column.
  func deselect(column: int) -> void: pass

  ## Removes the button at index `button_index` in column `column`.
  func erase_button(column: int, button_index: int) -> void: pass

  ## Returns the column's auto translate mode.
  func get_auto_translate_mode(column: int) -> int: pass

  ## Returns the text autowrap mode in the given `column`. By default it is `TextServer.AUTOWRAP_OFF`.
  func get_autowrap_mode(column: int) -> int: pass

  ## Returns the autowrap trim flags for the given `column`. By default, both `TextServer.BREAK_TRIM_START_EDGE_SPACES` and `TextServer.BREAK_TRIM_END_EDGE_SPACES` are enabled.
  func get_autowrap_trim_flags(column: int) -> int: pass

  ## Returns the `Texture2D` of the button at index `button_index` in column `column`.
  func get_button(column: int, button_index: int) -> Texture2D: pass

  ## Returns the button index if there is a button with ID `id` in column `column`, otherwise returns -1.
  func get_button_by_id(column: int, id: int) -> int: pass

  ## Returns the color of the button with ID `id` in column `column`. If the specified button does not exist, returns `Color.BLACK`.
  func get_button_color(column: int, id: int) -> Color: pass

  ## Returns the number of buttons in column `column`.
  func get_button_count(column: int) -> int: pass

  ## Returns the ID for the button at index `button_index` in column `column`.
  func get_button_id(column: int, button_index: int) -> int: pass

  ## Returns the tooltip text for the button at index `button_index` in column `column`.
  func get_button_tooltip_text(column: int, button_index: int) -> String: pass

  ## Returns the column's cell mode.
  func get_cell_mode(column: int) -> int: pass

  ## Returns a child item by its `index` (see `get_child_count`). This method is often used for iterating all children of an item.
  func get_child(index: int) -> TreeItem: pass

  ## Returns the number of child items.
  func get_child_count() -> int: pass

  ## Returns an array of references to the item's children.
  func get_children() -> TreeItem[]: pass

  ## Returns the custom background color of column `column`.
  func get_custom_bg_color(column: int) -> Color: pass

  ## Returns the custom color of column `column`.
  func get_custom_color(column: int) -> Color: pass

  ## Returns the custom callback of column `column`.
  func get_custom_draw_callback(column: int) -> Callable: pass

  ## Returns custom font used to draw text in the column `column`.
  func get_custom_font(column: int) -> Font: pass

  ## Returns custom font size used to draw text in the column `column`.
  func get_custom_font_size(column: int) -> int: pass

  ## Returns the given column's custom `StyleBox` used to draw the background.
  func get_custom_stylebox(column: int) -> StyleBox: pass

  ## Returns the given column's description for assistive apps.
  func get_description(column: int) -> String: pass

  ## Returns `true` if `expand_right` is set.
  func get_expand_right(column: int) -> bool: pass

  ## Returns the TreeItem's first child.
  func get_first_child() -> TreeItem: pass

  ## Returns the given column's icon `Texture2D`. Error if no icon is set.
  func get_icon(column: int) -> Texture2D: pass

  ## Returns the maximum allowed width of the icon in the given `column`.
  func get_icon_max_width(column: int) -> int: pass

  ## Returns the `Color` modulating the column's icon.
  func get_icon_modulate(column: int) -> Color: pass

  ## Returns the given column's icon overlay `Texture2D`.
  func get_icon_overlay(column: int) -> Texture2D: pass

  ## Returns the icon `Texture2D` region as `Rect2`.
  func get_icon_region(column: int) -> Rect2: pass

  ## Returns the node's order in the tree. For example, if called on the first child item the position is `0`.
  func get_index() -> int: pass

  ## Returns item's text language code.
  func get_language(column: int) -> String: pass

  ## Returns the metadata value that was set for the given column using `set_metadata`.
  func get_metadata(column: int) -> Variant: pass

  ## Returns the next sibling TreeItem in the tree or a `null` object if there is none.
  func get_next() -> TreeItem: pass

  ## Returns the next TreeItem in the tree (in the context of a depth-first search) or a `null` object if there is none.
  func get_next_in_tree(wrap: bool = false) -> TreeItem: pass

  ## Returns the next visible TreeItem in the tree (in the context of a depth-first search) or a `null` object if there is none.
  func get_next_visible(wrap: bool = false) -> TreeItem: pass

  ## Returns the parent TreeItem or a `null` object if there is none.
  func get_parent() -> TreeItem: pass

  ## Returns the previous sibling TreeItem in the tree or a `null` object if there is none.
  func get_prev() -> TreeItem: pass

  ## Returns the previous TreeItem in the tree (in the context of a depth-first search) or a `null` object if there is none.
  func get_prev_in_tree(wrap: bool = false) -> TreeItem: pass

  ## Returns the previous visible sibling TreeItem in the tree (in the context of a depth-first search) or a `null` object if there is none.
  func get_prev_visible(wrap: bool = false) -> TreeItem: pass

  ## Returns the value of a `CELL_MODE_RANGE` column.
  func get_range(column: int) -> float: pass

  ## Returns a dictionary containing the range parameters for a given column. The keys are "min", "max", "step", and "expr".
  func get_range_config(column: int) -> Dictionary: pass

  ## Returns the BiDi algorithm override set for this cell.
  func get_structured_text_bidi_override(column: int) -> int: pass

  ## Returns the additional BiDi options set for this cell.
  func get_structured_text_bidi_override_options(column: int) -> Array: pass

  ## Gets the suffix string shown after the column value.
  func get_suffix(column: int) -> String: pass

  ## Returns the given column's text.
  func get_text(column: int) -> String: pass

  ## Returns the given column's text alignment.
  func get_text_alignment(column: int) -> int: pass

  ## Returns item's text base writing direction.
  func get_text_direction(column: int) -> int: pass

  ## Returns the clipping behavior when the text exceeds the item's bounding rectangle in the given `column`. By default it is `TextServer.OVERRUN_TRIM_ELLIPSIS`.
  func get_text_overrun_behavior(column: int) -> int: pass

  ## Returns the given column's tooltip text.
  func get_tooltip_text(column: int) -> String: pass

  ## Returns the `Tree` that owns this TreeItem.
  func get_tree() -> Tree: pass

  ## Returns `true` if this `TreeItem` is allowed to accept children.
  func is_accepting_children() -> bool: pass

  ## Returns `true` if this `TreeItem`, or any of its descendants, is collapsed.
  func is_any_collapsed(only_visible: bool = false) -> bool: pass

  ## Returns `true` if the button at index `button_index` for the given `column` is disabled.
  func is_button_disabled(column: int, button_index: int) -> bool: pass

  ## Returns `true` if the given `column` is checked.
  func is_checked(column: int) -> bool: pass

  ## Returns `true` if the cell was made into a button with `set_custom_as_button`.
  func is_custom_set_as_button(column: int) -> bool: pass

  ## Returns `true` if the given `column` is multiline editable.
  func is_edit_multiline(column: int) -> bool: pass

  ## Returns `true` if the given `column` is editable.
  func is_editable(column: int) -> bool: pass

  ## Returns `true` if the given `column` is indeterminate.
  func is_indeterminate(column: int) -> bool: pass

  ## Returns `true` if the given `column` is selectable.
  func is_selectable(column: int) -> bool: pass

  ## Returns `true` if the given `column` is selected.
  func is_selected(column: int) -> bool: pass

  ## Returns `true` if `visible` is `true` and all its ancestors are also visible.
  func is_visible_in_tree() -> bool: pass

  ## Moves this TreeItem right after the given `item`.
  func move_after(item: TreeItem) -> void: pass

  ## Moves this TreeItem right before the given `item`.
  func move_before(item: TreeItem) -> void: pass

  ## Propagates this item's checked status to its children and parents for the given `column`. It is possible to process the items affected by this method call by connecting to `Tree.check_propagated_to_item`. The order that the items affected will be processed is as follows: the item invoking this method, children of that item, and finally parents of that item. If `emit_signal` is `false`, then `Tree.check_propagated_to_item` will not be emitted.
  func propagate_check(column: int, emit_signal: bool = true) -> void: pass

  ## Removes the given child `TreeItem` and all its children from the `Tree`. Note that it doesn't free the item from memory, so it can be reused later (see `add_child`). To completely remove a `TreeItem` use `Object.free`.
  func remove_child(child: TreeItem) -> void: pass

  ## Selects the given `column`. If `set_as_cursor` is `true`, the `Tree`'s cursor will be moved to this item (only matters if `Tree.select_mode` is set to `Tree.SELECT_MULTI`).
  func select(column: int, set_as_cursor: bool = true) -> void: pass

  ## Sets `TreeItem`'s ability to accept children.
  func set_accept_children(allowed: bool) -> void: pass

  ## Sets the given column's auto translate mode to `mode`.
  func set_auto_translate_mode(column: int, mode: int) -> void: pass

  ## Sets the autowrap mode in the given `column`. If set to something other than `TextServer.AUTOWRAP_OFF`, the text gets wrapped inside the cell's bounding rectangle.
  func set_autowrap_mode(column: int, autowrap_mode: int) -> void: pass

  ## Sets the autowrap trim flags for the given `column`. These flags control whether leading and trailing spaces are trimmed on wrapped lines. Set to `0` to disable all trimming.
  func set_autowrap_trim_flags(column: int, flags: int) -> void: pass

  ## Sets the given column's button `Texture2D` at index `button_index` to `button`.
  func set_button(column: int, button_index: int, button: Texture2D) -> void: pass

  ## Sets the given column's button color at index `button_index` to `color`.
  func set_button_color(column: int, button_index: int, color: Color) -> void: pass

  ## Sets the given column's button description at index `button_index` for assistive apps.
  func set_button_description(column: int, button_index: int, description: String) -> void: pass

  ## If `true`, disables the button at index `button_index` in the given `column`.
  func set_button_disabled(column: int, button_index: int, disabled: bool) -> void: pass

  ## Sets the tooltip text for the button at index `button_index` in the given `column`.
  func set_button_tooltip_text(column: int, button_index: int, tooltip: String) -> void: pass

  ## Sets the given column's cell mode to `mode`. This determines how the cell is displayed and edited.
  func set_cell_mode(column: int, mode: int) -> void: pass

  ## If `checked` is `true`, the given `column` is checked. Clears column's indeterminate status.
  func set_checked(column: int, checked: bool) -> void: pass

  ## Collapses or uncollapses this `TreeItem` and all the descendants of this item.
  func set_collapsed_recursive(enable: bool) -> void: pass

  ## Makes a cell with `CELL_MODE_CUSTOM` display as a non-flat button with a `StyleBox`.
  func set_custom_as_button(column: int, enable: bool) -> void: pass

  ## Sets the given column's custom background color and whether to just use it as an outline.
  func set_custom_bg_color(column: int, color: Color, just_outline: bool = false) -> void: pass

  ## Sets the given column's custom color.
  func set_custom_color(column: int, color: Color) -> void: pass

  ## Sets the given column's custom draw callback to the `callback` method on `object`.
  func set_custom_draw(column: int, object: Object, callback: StringName) -> void: pass

  ## Sets the given column's custom draw callback. Use an empty `Callable` ([code skip-lint]Callable()[/code]) to clear the custom callback. The cell has to be in `CELL_MODE_CUSTOM` to use this feature.
  func set_custom_draw_callback(column: int, callback: Callable) -> void: pass

  ## Sets custom font used to draw text in the given `column`.
  func set_custom_font(column: int, font: Font) -> void: pass

  ## Sets custom font size used to draw text in the given `column`.
  func set_custom_font_size(column: int, font_size: int) -> void: pass

  ## Sets the given column's custom `StyleBox` used to draw the background.
  func set_custom_stylebox(column: int, stylebox: StyleBox) -> void: pass

  ## Sets the given column's description for assistive apps.
  func set_description(column: int, description: String) -> void: pass

  ## If `multiline` is `true`, the given `column` is multiline editable.
  func set_edit_multiline(column: int, multiline: bool) -> void: pass

  ## If `enabled` is `true`, the given `column` is editable.
  func set_editable(column: int, enabled: bool) -> void: pass

  ## If `enable` is `true`, the given `column` is expanded to the right.
  func set_expand_right(column: int, enable: bool) -> void: pass

  ## Sets the given cell's icon `Texture2D`. If the cell is in `CELL_MODE_ICON` mode, the icon is displayed in the center of the cell. Otherwise, the icon is displayed before the cell's text. `CELL_MODE_RANGE` does not display an icon.
  func set_icon(column: int, texture: Texture2D) -> void: pass

  ## Sets the maximum allowed width of the icon in the given `column`. This limit is applied on top of the default size of the icon and on top of [theme_item Tree.icon_max_width]. The height is adjusted according to the icon's ratio.
  func set_icon_max_width(column: int, width: int) -> void: pass

  ## Modulates the given column's icon with `modulate`.
  func set_icon_modulate(column: int, modulate: Color) -> void: pass

  ## Sets the given cell's icon overlay `Texture2D`. The cell has to be in `CELL_MODE_ICON` mode, and icon has to be set. Overlay is drawn on top of icon, in the bottom left corner.
  func set_icon_overlay(column: int, texture: Texture2D) -> void: pass

  ## Sets the given column's icon's texture region.
  func set_icon_region(column: int, region: Rect2) -> void: pass

  ## If `indeterminate` is `true`, the given `column` is marked indeterminate.
  func set_indeterminate(column: int, indeterminate: bool) -> void: pass

  ## Sets the language code of the given `column`'s text to `language`. This is used for line-breaking and text shaping algorithms. If `language` is empty, the current locale is used.
  func set_language(column: int, language: String) -> void: pass

  ## Sets the metadata value for the given column, which can be retrieved later using `get_metadata`. This can be used, for example, to store a reference to the original data.
  func set_metadata(column: int, meta: Variant) -> void: pass

  ## Sets the value of a `CELL_MODE_RANGE` column.
  func set_range(column: int, value: float) -> void: pass

  ## Sets the range of accepted values for a column. The column must be in the `CELL_MODE_RANGE` mode.
  func set_range_config(column: int, min: float, max: float, step: float, expr: bool = false) -> void: pass

  ## If `selectable` is `true`, the given `column` is selectable.
  func set_selectable(column: int, selectable: bool) -> void: pass

  ## Set BiDi algorithm override for the structured text. Has effect for cells that display text.
  func set_structured_text_bidi_override(column: int, parser: int) -> void: pass

  ## Set additional options for BiDi override. Has effect for cells that display text.
  func set_structured_text_bidi_override_options(column: int, args: Array) -> void: pass

  ## Sets a string to be shown after a column's value (for example, a unit abbreviation).
  func set_suffix(column: int, text: String) -> void: pass

  ## Sets the given column's text value.
  func set_text(column: int, text: String) -> void: pass

  ## Sets the given column's text alignment to `text_alignment`.
  func set_text_alignment(column: int, text_alignment: int) -> void: pass

  ## Sets item's text base writing direction.
  func set_text_direction(column: int, direction: int) -> void: pass

  ## Sets the clipping behavior when the text exceeds the item's bounding rectangle in the given `column`.
  func set_text_overrun_behavior(column: int, overrun_behavior: int) -> void: pass

  ## Sets the given column's tooltip text.
  func set_tooltip_text(column: int, tooltip: String) -> void: pass

  ## Uncollapses all `TreeItem`s necessary to reveal this `TreeItem`, i.e. all ancestor `TreeItem`s.
  func uncollapse_tree() -> void: pass

  ## If `true`, the TreeItem is collapsed.
  var collapsed: bool

  ## The custom minimum height.
  var custom_minimum_height: int

  ## If `true`, folding is disabled for this TreeItem.
  var disable_folding: bool

  ## If `true`, the `TreeItem` is visible (default).
  var visible: bool

  ## Cell shows a string label, optionally with an icon. When editable, the text can be edited using a `LineEdit`, or a `TextEdit` popup if `set_edit_multiline` is used.
  const CELL_MODE_STRING = 0

  ## Cell shows a checkbox, optionally with text and an icon. The checkbox can be pressed, released, or indeterminate (via `set_indeterminate`). The checkbox can't be clicked unless the cell is editable.
  const CELL_MODE_CHECK = 1

  ## Cell shows a numeric range. When editable, it can be edited using a range slider. Use `set_range` to set the value and `set_range_config` to configure the range.
  const CELL_MODE_RANGE = 2

  ## Cell shows an icon. It can't be edited nor display text. The icon is always centered within the cell.
  const CELL_MODE_ICON = 3

  ## Cell shows as a clickable button. It will display an arrow similar to `OptionButton`, but doesn't feature a dropdown (for that you can use `CELL_MODE_RANGE`). Clicking the button emits the `Tree.item_edited` signal. The button is flat by default, you can use `set_custom_as_button` to display it with a `StyleBox`.
  const CELL_MODE_CUSTOM = 4
