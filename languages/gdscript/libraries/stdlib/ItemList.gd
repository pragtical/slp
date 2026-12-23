## A vertical list of selectable items with one or multiple columns.
class ItemList extends Control:

  ## Adds an item to the item list with no text, only an icon. Returns the index of an added item.
  func add_icon_item(icon: Texture2D, selectable: bool = true) -> int: pass

  ## Adds an item to the item list with specified text. Returns the index of an added item.
  func add_item(text: String, icon: Texture2D = null, selectable: bool = true) -> int: pass

  ## Ensures the currently selected item (the first selected item if multiple selection is enabled) is visible, adjusting the scroll position as necessary to place the item at the center of the list if possible. See also `ensure_current_is_visible`.
  func center_on_current(center_verically: bool = true, center_horizontally: bool = true) -> void: pass

  ## Removes all items from the list.
  func clear() -> void: pass

  ## Ensures the item associated with the specified index is not selected.
  func deselect(idx: int) -> void: pass

  ## Ensures there are no items selected.
  func deselect_all() -> void: pass

  ## Ensures the currently selected item (the first selected item if multiple selection is enabled) is visible, adjusting the scroll position as necessary. See also `center_on_current`.
  func ensure_current_is_visible() -> void: pass

  ## Forces an update to the list size based on its items. This happens automatically whenever size of the items, or other relevant settings like `auto_height`, change. The method can be used to trigger the update ahead of next drawing pass.
  func force_update_list_size() -> void: pass

  ## Returns the horizontal scrollbar.
  func get_h_scroll_bar() -> HScrollBar: pass

  ## Returns the item index at the given `position`.
  func get_item_at_position(position: Vector2, exact: bool = false) -> int: pass

  ## Returns item's auto translate mode.
  func get_item_auto_translate_mode(idx: int) -> int: pass

  ## Returns the custom background color of the item specified by `idx` index.
  func get_item_custom_bg_color(idx: int) -> Color: pass

  ## Returns the custom foreground color of the item specified by `idx` index.
  func get_item_custom_fg_color(idx: int) -> Color: pass

  ## Returns the icon associated with the specified index.
  func get_item_icon(idx: int) -> Texture2D: pass

  ## Returns a `Color` modulating item's icon at the specified index.
  func get_item_icon_modulate(idx: int) -> Color: pass

  ## Returns the region of item's icon used. The whole icon will be used if the region has no area.
  func get_item_icon_region(idx: int) -> Rect2: pass

  ## Returns item's text language code.
  func get_item_language(idx: int) -> String: pass

  ## Returns the metadata value of the specified index.
  func get_item_metadata(idx: int) -> Variant: pass

  ## Returns the position and size of the item with the specified index, in the coordinate system of the `ItemList` node. If `expand` is `true` the last column expands to fill the rest of the row.
  func get_item_rect(idx: int, expand: bool = true) -> Rect2: pass

  ## Returns the text associated with the specified index.
  func get_item_text(idx: int) -> String: pass

  ## Returns item's text base writing direction.
  func get_item_text_direction(idx: int) -> int: pass

  ## Returns the tooltip hint associated with the specified index.
  func get_item_tooltip(idx: int) -> String: pass

  ## Returns an array with the indexes of the selected items.
  func get_selected_items() -> PackedInt32Array: pass

  ## Returns the vertical scrollbar.
  func get_v_scroll_bar() -> VScrollBar: pass

  ## Returns `true` if one or more items are selected.
  func is_anything_selected() -> bool: pass

  ## Returns `true` if the item at the specified index is disabled.
  func is_item_disabled(idx: int) -> bool: pass

  ## Returns `true` if the item icon will be drawn transposed, i.e. the X and Y axes are swapped.
  func is_item_icon_transposed(idx: int) -> bool: pass

  ## Returns `true` if the item at the specified index is selectable.
  func is_item_selectable(idx: int) -> bool: pass

  ## Returns `true` if the tooltip is enabled for specified item index.
  func is_item_tooltip_enabled(idx: int) -> bool: pass

  ## Returns `true` if the item at the specified index is currently selected.
  func is_selected(idx: int) -> bool: pass

  ## Moves item from index `from_idx` to `to_idx`.
  func move_item(from_idx: int, to_idx: int) -> void: pass

  ## Removes the item specified by `idx` index from the list.
  func remove_item(idx: int) -> void: pass

  ## Selects the item at the specified index.
  func select(idx: int, single: bool = true) -> void: pass

  ## Sets the auto translate mode of the item associated with the specified index.
  func set_item_auto_translate_mode(idx: int, mode: int) -> void: pass

  ## Sets the background color of the item specified by `idx` index to the specified `Color`.
  func set_item_custom_bg_color(idx: int, custom_bg_color: Color) -> void: pass

  ## Sets the foreground color of the item specified by `idx` index to the specified `Color`.
  func set_item_custom_fg_color(idx: int, custom_fg_color: Color) -> void: pass

  ## Disables (or enables) the item at the specified index.
  func set_item_disabled(idx: int, disabled: bool) -> void: pass

  ## Sets (or replaces) the icon's `Texture2D` associated with the specified index.
  func set_item_icon(idx: int, icon: Texture2D) -> void: pass

  ## Sets a modulating `Color` of the item associated with the specified index.
  func set_item_icon_modulate(idx: int, modulate: Color) -> void: pass

  ## Sets the region of item's icon used. The whole icon will be used if the region has no area.
  func set_item_icon_region(idx: int, rect: Rect2) -> void: pass

  ## Sets whether the item icon will be drawn transposed.
  func set_item_icon_transposed(idx: int, transposed: bool) -> void: pass

  ## Sets the language code of the text for the item at the given index to `language`. This is used for line-breaking and text shaping algorithms. If `language` is empty, the current locale is used.
  func set_item_language(idx: int, language: String) -> void: pass

  ## Sets a value (of any type) to be stored with the item associated with the specified index.
  func set_item_metadata(idx: int, metadata: Variant) -> void: pass

  ## Allows or disallows selection of the item associated with the specified index.
  func set_item_selectable(idx: int, selectable: bool) -> void: pass

  ## Sets text of the item associated with the specified index.
  func set_item_text(idx: int, text: String) -> void: pass

  ## Sets item's text base writing direction.
  func set_item_text_direction(idx: int, direction: int) -> void: pass

  ## Sets the tooltip hint for the item associated with the specified index.
  func set_item_tooltip(idx: int, tooltip: String) -> void: pass

  ## Sets whether the tooltip hint is enabled for specified item index.
  func set_item_tooltip_enabled(idx: int, enable: bool) -> void: pass

  ## Sorts items in the list by their text.
  func sort_items_by_text() -> void: pass

  ## Emitted when any mouse click is issued within the rect of the list but on empty space.
  signal empty_clicked(at_position: Vector2, mouse_button_index: int)

  ## Emitted when specified list item is activated via double-clicking or by pressing `kbd`Enter[/kbd].
  signal item_activated(index: int)

  ## Emitted when specified list item has been clicked with any mouse button.
  signal item_clicked(index: int, at_position: Vector2, mouse_button_index: int)

  ## Emitted when specified item has been selected. Only applicable in single selection mode.
  signal item_selected(index: int)

  ## Emitted when a multiple selection is altered on a list allowing multiple selection.
  signal multi_selected(index: int, selected: bool)

  ## If `true`, the currently selected item can be selected again.
  var allow_reselect: bool

  ## If `true`, right mouse button click can select items.
  var allow_rmb_select: bool

  ## If `true`, allows navigating the `ItemList` with letter keys through incremental search.
  var allow_search: bool

  ## If `true`, the control will automatically resize the height to fit its content.
  var auto_height: bool

  ## If `true`, the control will automatically resize the width to fit its content.
  var auto_width: bool

  ## Overrides `Control.clip_contents` on `ItemList`. Defaults to `true`.
  var clip_contents: bool

  ## The width all columns will be adjusted to.
  var fixed_column_width: int

  ## The size all icons will be adjusted to.
  var fixed_icon_size: Vector2i

  ## Overrides `Control.focus_mode` on `ItemList`. Defaults to `2`.
  var focus_mode: int

  ## The icon position, whether above or to the left of the text. See the `IconMode` constants.
  var icon_mode: int

  ## The scale of icon applied after `fixed_icon_size` and transposing takes effect.
  var icon_scale: float

  ## The number of items currently in the list.
  var item_count: int

  ## If `true`, the item at `index` is disabled.
  var item_{index}/disabled: bool

  ## The icon of the item at `index`.
  var item_{index}/icon: Texture2D

  ## If `true`, the item at `index` is selectable.
  var item_{index}/selectable: bool

  ## The text of the item at `index`.
  var item_{index}/text: String

  ## Maximum columns the list will have.
  var max_columns: int

  ## Maximum lines of text allowed in each item. Space will be reserved even when there is not enough lines of text to display.
  var max_text_lines: int

  ## Whether all columns will have the same width.
  var same_column_width: bool

  ## The way which scroll hints (indicators that show that the content can still be scrolled in a certain direction) will be shown.
  var scroll_hint_mode: int

  ## Allows single or multiple item selection. See the `SelectMode` constants.
  var select_mode: int

  ## The clipping behavior when the text exceeds an item's bounding rectangle.
  var text_overrun_behavior: int

  ## If `true`, the scroll hint texture will be tiled instead of stretched. See `scroll_hint_mode`.
  var tile_scroll_hint: bool

  ## If `true`, the control will automatically move items into a new row to fit its content. See also `HFlowContainer` for this behavior.
  var wraparound_items: bool

  ## Icon is drawn above the text.
  const ICON_MODE_TOP = 0

  ## Icon is drawn to the left of the text.
  const ICON_MODE_LEFT = 1

  ## Only allow selecting a single item.
  const SELECT_SINGLE = 0

  ## Allows selecting multiple items by holding `kbd`Ctrl[/kbd] or `kbd`Shift[/kbd].
  const SELECT_MULTI = 1

  ## Allows selecting multiple items by toggling them on and off.
  const SELECT_TOGGLE = 2

  ## Scroll hints will never be shown.
  const SCROLL_HINT_MODE_DISABLED = 0

  ## Scroll hints will be shown at the top and bottom.
  const SCROLL_HINT_MODE_BOTH = 1

  ## Only the top scroll hint will be shown.
  const SCROLL_HINT_MODE_TOP = 2

  ## Only the bottom scroll hint will be shown.
  const SCROLL_HINT_MODE_BOTTOM = 3
