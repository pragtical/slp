## A control used to show a set of internal `TreeItem`s in a hierarchical structure.
class Tree extends Control:

  ## Clears the tree. This removes all items.
  func clear() -> void: pass

  ## Creates an item in the tree and adds it as a child of `parent`, which can be either a valid `TreeItem` or `null`.
  func create_item(parent: TreeItem = null, index: int = -1) -> TreeItem: pass

  ## Deselects all tree items (rows and columns). In `SELECT_MULTI` mode also removes selection cursor.
  func deselect_all() -> void: pass

  ## Edits the selected tree item as if it was clicked.
  func edit_selected(force_edit: bool = false) -> bool: pass

  ## Makes the currently focused cell visible.
  func ensure_cursor_is_visible() -> void: pass

  ## Returns the button ID at `position`, or -1 if no button is there.
  func get_button_id_at_position(position: Vector2) -> int: pass

  ## Returns the column index at `position`, or -1 if no item is there.
  func get_column_at_position(position: Vector2) -> int: pass

  ## Returns the expand ratio assigned to the column.
  func get_column_expand_ratio(column: int) -> int: pass

  ## Returns the column's title.
  func get_column_title(column: int) -> String: pass

  ## Returns the column title alignment.
  func get_column_title_alignment(column: int) -> int: pass

  ## Returns column title base writing direction.
  func get_column_title_direction(column: int) -> int: pass

  ## Returns column title language code.
  func get_column_title_language(column: int) -> String: pass

  ## Returns the column title's tooltip text.
  func get_column_title_tooltip_text(column: int) -> String: pass

  ## Returns the column's width in pixels.
  func get_column_width(column: int) -> int: pass

  ## Returns the internal canvas item designated for custom drawing. See `TreeItem.set_custom_draw_callback`.
  func get_custom_drawing_canvas_item() -> RID: pass

  ## Returns the rectangle for custom popups. Helper to create custom cell controls that display a popup. See `TreeItem.set_cell_mode`.
  func get_custom_popup_rect() -> Rect2: pass

  ## Returns the drop section at `position`, as permitted by enabled `DropModeFlags`.
  func get_drop_section_at_position(position: Vector2) -> int: pass

  ## Returns the currently edited item. Can be used with `item_edited` to get the item that was modified.
  func get_edited() -> TreeItem: pass

  ## Returns the column for the currently edited item.
  func get_edited_column() -> int: pass

  ## Returns the rectangle area for the specified `TreeItem`. If `column` is specified, only get the position and size of that column, otherwise get the rectangle containing all columns. If a button index is specified, the rectangle of that button will be returned.
  func get_item_area_rect(item: TreeItem, column: int = -1, button_index: int = -1) -> Rect2: pass

  ## Returns the tree item at the specified position (relative to the tree origin position).
  func get_item_at_position(position: Vector2) -> TreeItem: pass

  ## Returns the next selected `TreeItem` after the given one, or `null` if the end is reached.
  func get_next_selected(from: TreeItem) -> TreeItem: pass

  ## Returns the last pressed button's index.
  func get_pressed_button() -> int: pass

  ## Returns the tree's root item, or `null` if the tree is empty.
  func get_root() -> TreeItem: pass

  ## Returns the current scrolling position.
  func get_scroll() -> Vector2: pass

  ## Returns the currently focused item, or `null` if no item is focused.
  func get_selected() -> TreeItem: pass

  ## Returns the currently focused column, or -1 if no column is focused.
  func get_selected_column() -> int: pass

  ## Returns `true` if the column has enabled clipping (see `set_column_clip_content`).
  func is_column_clipping_content(column: int) -> bool: pass

  ## Returns `true` if the column has enabled expanding (see `set_column_expand`).
  func is_column_expanding(column: int) -> bool: pass

  ## Causes the `Tree` to jump to the specified `TreeItem`.
  func scroll_to_item(item: TreeItem, center_on_item: bool = false) -> void: pass

  ## Allows to enable clipping for column's content, making the content size ignored.
  func set_column_clip_content(column: int, enable: bool) -> void: pass

  ## Overrides the calculated minimum width of a column. It can be set to `0` to restore the default behavior. Columns that have the "Expand" flag will use their "min_width" in a similar fashion to `Control.size_flags_stretch_ratio`.
  func set_column_custom_minimum_width(column: int, min_width: int) -> void: pass

  ## If `true`, the column will have the "Expand" flag of `Control`. Columns that have the "Expand" flag will use their expand ratio in a similar fashion to `Control.size_flags_stretch_ratio` (see `set_column_expand_ratio`).
  func set_column_expand(column: int, expand: bool) -> void: pass

  ## Sets the relative expand ratio for a column. See `set_column_expand`.
  func set_column_expand_ratio(column: int, ratio: int) -> void: pass

  ## Sets the title of a column.
  func set_column_title(column: int, title: String) -> void: pass

  ## Sets the column title alignment. Note that [constant @GlobalScope.HORIZONTAL_ALIGNMENT_FILL] is not supported for column titles.
  func set_column_title_alignment(column: int, title_alignment: int) -> void: pass

  ## Sets column title base writing direction.
  func set_column_title_direction(column: int, direction: int) -> void: pass

  ## Sets the language code of the given `column`'s title to `language`. This is used for line-breaking and text shaping algorithms. If `language` is empty, the current locale is used.
  func set_column_title_language(column: int, language: String) -> void: pass

  ## Sets the column title's tooltip text.
  func set_column_title_tooltip_text(column: int, tooltip_text: String) -> void: pass

  ## Selects the specified `TreeItem` and column.
  func set_selected(item: TreeItem, column: int) -> void: pass

  ## Emitted when a button on the tree was pressed (see `TreeItem.add_button`).
  signal button_clicked(item: TreeItem, column: int, id: int, mouse_button_index: int)

  ## Emitted when a cell is selected.
  signal cell_selected()

  ## Emitted when `TreeItem.propagate_check` is called. Connect to this signal to process the items that are affected when `TreeItem.propagate_check` is invoked. The order that the items affected will be processed is as follows: the item that invoked the method, children of that item, and finally parents of that item.
  signal check_propagated_to_item(item: TreeItem, column: int)

  ## Emitted when a column's title is clicked with either `MOUSE_BUTTON_LEFT` or `MOUSE_BUTTON_RIGHT`.
  signal column_title_clicked(column: int, mouse_button_index: int)

  ## Emitted when an item with `TreeItem.CELL_MODE_CUSTOM` is clicked with a mouse button.
  signal custom_item_clicked(mouse_button_index: int)

  ## Emitted when a cell with the `TreeItem.CELL_MODE_CUSTOM` is clicked to be edited.
  signal custom_popup_edited(arrow_clicked: bool)

  ## Emitted when a mouse button is clicked in the empty space of the tree.
  signal empty_clicked(click_position: Vector2, mouse_button_index: int)

  ## Emitted when an item is double-clicked, or selected with a `ui_accept` input event (e.g. using `kbd`Enter[/kbd] or `kbd`Space[/kbd] on the keyboard).
  signal item_activated()

  ## Emitted when an item is expanded or collapsed by clicking on the folding arrow or through code.
  signal item_collapsed(item: TreeItem)

  ## Emitted when an item is edited.
  signal item_edited()

  ## Emitted when an item's icon is double-clicked. For a signal that emits when any part of the item is double-clicked, see `item_activated`.
  signal item_icon_double_clicked()

  ## Emitted when an item is selected with a mouse button.
  signal item_mouse_selected(mouse_position: Vector2, mouse_button_index: int)

  ## Emitted when an item is selected.
  signal item_selected()

  ## Emitted instead of `item_selected` if `select_mode` is set to `SELECT_MULTI`.
  signal multi_selected(item: TreeItem, column: int, selected: bool)

  ## Emitted when a left mouse button click does not select any item.
  signal nothing_selected()

  ## If `true`, the currently selected cell may be selected again.
  var allow_reselect: bool

  ## If `true`, a right mouse button click can select items.
  var allow_rmb_select: bool

  ## If `true`, allows navigating the `Tree` with letter keys through incremental search.
  var allow_search: bool

  ## If `true`, tree items with no tooltip assigned display their text as their tooltip. See also `TreeItem.get_tooltip_text` and `TreeItem.get_button_tooltip_text`.
  var auto_tooltip: bool

  ## Overrides `Control.clip_contents` on `Tree`. Defaults to `true`.
  var clip_contents: bool

  ## If `true`, column titles are visible.
  var column_titles_visible: bool

  ## The number of columns.
  var columns: int

  ## The drop mode as an OR combination of flags. See `DropModeFlags` constants. Once dropping is done, reverts to `DROP_MODE_DISABLED`. Setting this during `Control._can_drop_data` is recommended.
  var drop_mode_flags: int

  ## If `true`, tree items will unfold when hovered over during a drag-and-drop. The delay for when this happens is dictated by [theme_item dragging_unfold_wait_msec].
  var enable_drag_unfolding: bool

  ## If `true`, recursive folding is enabled for this `Tree`. Holding down `kbd`Shift[/kbd] while clicking the fold arrow or using `ui_right`/`ui_left` shortcuts collapses or uncollapses the `TreeItem` and all its descendants.
  var enable_recursive_folding: bool

  ## Overrides `Control.focus_mode` on `Tree`. Defaults to `2`.
  var focus_mode: int

  ## If `true`, the folding arrow is hidden.
  var hide_folding: bool

  ## If `true`, the tree's root is hidden.
  var hide_root: bool

  ## The way which scroll hints (indicators that show that the content can still be scrolled in a certain direction) will be shown.
  var scroll_hint_mode: int

  ## If `true`, enables horizontal scrolling.
  var scroll_horizontal_enabled: bool

  ## If `true`, enables vertical scrolling.
  var scroll_vertical_enabled: bool

  ## Allows single or multiple selection. See the `SelectMode` constants.
  var select_mode: int

  ## If `true`, the scroll hint texture will be tiled instead of stretched. See `scroll_hint_mode`.
  var tile_scroll_hint: bool

  ## Allows selection of a single cell at a time. From the perspective of items, only a single item is allowed to be selected. And there is only one column selected in the selected item.
  const SELECT_SINGLE = 0

  ## Allows selection of a single row at a time. From the perspective of items, only a single items is allowed to be selected. And all the columns are selected in the selected item.
  const SELECT_ROW = 1

  ## Allows selection of multiple cells at the same time. From the perspective of items, multiple items are allowed to be selected. And there can be multiple columns selected in each selected item.
  const SELECT_MULTI = 2

  ## Disables all drop sections.
  const DROP_MODE_DISABLED = 0

  ## Enables the "on item" drop section. This drop section covers the entire item.
  const DROP_MODE_ON_ITEM = 1

  ## Enables "above item" and "below item" drop sections. The "above item" drop section covers the top half of the item, while the "below item" drop section covers the bottom half, and extends downward to the left of any children.
  const DROP_MODE_INBETWEEN = 2

  ## Scroll hints will never be shown.
  const SCROLL_HINT_MODE_DISABLED = 0

  ## Scroll hints will be shown at the top and bottom.
  const SCROLL_HINT_MODE_BOTH = 1

  ## Only the top scroll hint will be shown.
  const SCROLL_HINT_MODE_TOP = 2

  ## Only the bottom scroll hint will be shown.
  const SCROLL_HINT_MODE_BOTTOM = 3
