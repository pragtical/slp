## A multiline text editor.
class TextEdit extends Control:

  ## Override this method to define what happens when the user presses the backspace key.
  func _backspace(caret_index: int) -> void: pass

  ## Override this method to define what happens when the user performs a copy operation.
  func _copy(caret_index: int) -> void: pass

  ## Override this method to define what happens when the user performs a cut operation.
  func _cut(caret_index: int) -> void: pass

  ## Override this method to define what happens when the user types in the provided key `unicode_char`.
  func _handle_unicode_input(unicode_char: int, caret_index: int) -> void: pass

  ## Override this method to define what happens when the user performs a paste operation.
  func _paste(caret_index: int) -> void: pass

  ## Override this method to define what happens when the user performs a paste operation with middle mouse button.
  func _paste_primary_clipboard(caret_index: int) -> void: pass

  ## Adds a new caret at the given location. Returns the index of the new caret, or `-1` if the location is invalid.
  func add_caret(line: int, column: int) -> int: pass

  ## Adds an additional caret above or below every caret. If `below` is `true` the new caret will be added below and above otherwise.
  func add_caret_at_carets(below: bool) -> void: pass

  ## Register a new gutter to this `TextEdit`. Use `at` to have a specific gutter order. A value of `-1` appends the gutter to the right.
  func add_gutter(at: int = -1) -> void: pass

  ## Adds a selection and a caret for the next occurrence of the current selection. If there is no active selection, selects word under caret.
  func add_selection_for_next_occurrence() -> void: pass

  ## This method does nothing.
  func adjust_carets_after_edit(caret: int, from_line: int, from_col: int, to_line: int, to_col: int) -> void: pass

  ## Adjust the viewport so the caret is visible.
  func adjust_viewport_to_caret(caret_index: int = 0) -> void: pass

  ## Applies text from the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME) to each caret and closes the IME if it is open.
  func apply_ime() -> void: pass

  ## Called when the user presses the backspace key. Can be overridden with `_backspace`.
  func backspace(caret_index: int = -1) -> void: pass

  ## Starts a multipart edit. All edits will be treated as one action until `end_complex_operation` is called.
  func begin_complex_operation() -> void: pass

  ## Starts an edit for multiple carets. The edit must be ended with `end_multicaret_edit`. Multicaret edits can be used to edit text at multiple carets and delay merging the carets until the end, so the caret indexes aren't affected immediately. `begin_multicaret_edit` and `end_multicaret_edit` can be nested, and the merge will happen at the last `end_multicaret_edit`.
  func begin_multicaret_edit() -> void: pass

  ## Closes the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME) if it is open. Any text in the IME will be lost.
  func cancel_ime() -> void: pass

  ## Centers the viewport on the line the editing caret is at. This also resets the `scroll_horizontal` value to `0`.
  func center_viewport_to_caret(caret_index: int = 0) -> void: pass

  ## Clears all text and related state. This clears the text content, selections, carets, and gutter line data. If `editable` is `false`, clears the undo history, otherwise preserves it. Does not reset other values (such as `placeholder_text`, font, colors) to their defaults.
  func clear() -> void: pass

  ## Clears the undo history.
  func clear_undo_history() -> void: pass

  ## Collapse all carets in the given range to the `from_line` and `from_column` position.
  func collapse_carets(from_line: int, from_column: int, to_line: int, to_column: int, inclusive: bool = false) -> void: pass

  ## Copies the current text selection. Can be overridden with `_copy`.
  func copy(caret_index: int = -1) -> void: pass

  ## Cuts the current selection. Can be overridden with `_cut`.
  func cut(caret_index: int = -1) -> void: pass

  ## Deletes the selected text.
  func delete_selection(caret_index: int = -1) -> void: pass

  ## Deselects the current selection.
  func deselect(caret_index: int = -1) -> void: pass

  ## Marks the end of steps in the current action started with `start_action`.
  func end_action() -> void: pass

  ## Ends a multipart edit, started with `begin_complex_operation`. If called outside a complex operation, the current operation is pushed onto the undo/redo stack.
  func end_complex_operation() -> void: pass

  ## Ends an edit for multiple carets, that was started with `begin_multicaret_edit`. If this was the last `end_multicaret_edit` and `merge_overlapping_carets` was called, carets will be merged.
  func end_multicaret_edit() -> void: pass

  ## Returns the column the editing caret is at.
  func get_caret_column(caret_index: int = 0) -> int: pass

  ## Returns the number of carets in this `TextEdit`.
  func get_caret_count() -> int: pass

  ## Returns the caret pixel draw position.
  func get_caret_draw_pos(caret_index: int = 0) -> Vector2: pass

  ## Returns a list of caret indexes in their edit order, this done from bottom to top. Edit order refers to the way actions such as `insert_text_at_caret` are applied.
  func get_caret_index_edit_order() -> PackedInt32Array: pass

  ## Returns the line the editing caret is on.
  func get_caret_line(caret_index: int = 0) -> int: pass

  ## Returns the wrap index the editing caret is on.
  func get_caret_wrap_index(caret_index: int = 0) -> int: pass

  ## Returns the first column containing a non-whitespace character on the given line. If there is only whitespace, returns the number of characters.
  func get_first_non_whitespace_column(line: int) -> int: pass

  ## Returns the first visible line.
  func get_first_visible_line() -> int: pass

  ## Returns the number of gutters registered.
  func get_gutter_count() -> int: pass

  ## Returns the name of the gutter at the given index.
  func get_gutter_name(gutter: int) -> String: pass

  ## Returns the type of the gutter at the given index. Gutters can contain icons, text, or custom visuals.
  func get_gutter_type(gutter: int) -> int: pass

  ## Returns the width of the gutter at the given index.
  func get_gutter_width(gutter: int) -> int: pass

  ## Returns the `HScrollBar` used by `TextEdit`.
  func get_h_scroll_bar() -> HScrollBar: pass

  ## Returns the indent level of the given line. This is the number of spaces and tabs at the beginning of the line, with the tabs taking the tab size into account (see `get_tab_size`).
  func get_indent_level(line: int) -> int: pass

  ## Returns the last visible line. Use `get_last_full_visible_line_wrap_index` for the wrap index.
  func get_last_full_visible_line() -> int: pass

  ## Returns the last visible wrap index of the last visible line.
  func get_last_full_visible_line_wrap_index() -> int: pass

  ## Returns the last unhidden line in the entire `TextEdit`.
  func get_last_unhidden_line() -> int: pass

  ## Returns the text of a specific line.
  func get_line(line: int) -> String: pass

  ## Returns the custom background color of the given line. If no color is set, returns `Color(0, 0, 0, 0)`.
  func get_line_background_color(line: int) -> Color: pass

  ## Returns the line and column at the given position. In the returned vector, `x` is the column and `y` is the line.
  func get_line_column_at_pos(position: Vector2i, clamp_line: bool = true, clamp_column: bool = true) -> Vector2i: pass

  ## Returns the number of lines in the text.
  func get_line_count() -> int: pass

  ## Returns the icon currently in `gutter` at `line`. This only works when the gutter type is `GUTTER_TYPE_ICON` (see `set_gutter_type`).
  func get_line_gutter_icon(line: int, gutter: int) -> Texture2D: pass

  ## Returns the color currently in `gutter` at `line`.
  func get_line_gutter_item_color(line: int, gutter: int) -> Color: pass

  ## Returns the metadata currently in `gutter` at `line`.
  func get_line_gutter_metadata(line: int, gutter: int) -> Variant: pass

  ## Returns the text currently in `gutter` at `line`. This only works when the gutter type is `GUTTER_TYPE_STRING` (see `set_gutter_type`).
  func get_line_gutter_text(line: int, gutter: int) -> String: pass

  ## Returns the maximum value of the line height among all lines.
  func get_line_height() -> int: pass

  ## Returns an `Array` of line ranges where `x` is the first line and `y` is the last line. All lines within these ranges will have a caret on them or be part of a selection. Each line will only be part of one line range, even if it has multiple carets on it.
  func get_line_ranges_from_carets(only_selections: bool = false, merge_adjacent: bool = true) -> Vector2i[]: pass

  ## Returns the width in pixels of the `wrap_index` on `line`.
  func get_line_width(line: int, wrap_index: int = -1) -> int: pass

  ## Returns line text as it is currently displayed, including IME composition string.
  func get_line_with_ime(line: int) -> String: pass

  ## Returns the number of times the given line is wrapped.
  func get_line_wrap_count(line: int) -> int: pass

  ## Returns the wrap index of the given column on the given line. This ranges from `0` to `get_line_wrap_count`.
  func get_line_wrap_index_at_column(line: int, column: int) -> int: pass

  ## Returns an array of `String`s representing each wrapped index.
  func get_line_wrapped_text(line: int) -> PackedStringArray: pass

  ## Returns the local mouse position adjusted for the text direction.
  func get_local_mouse_pos() -> Vector2: pass

  ## Returns the `PopupMenu` of this `TextEdit`. By default, this menu is displayed when right-clicking on the `TextEdit`.
  func get_menu() -> PopupMenu: pass

  ## Returns the equivalent minimap line at `position`.
  func get_minimap_line_at_pos(position: Vector2i) -> int: pass

  ## Returns the number of lines that may be drawn on the minimap.
  func get_minimap_visible_lines() -> int: pass

  ## Returns the correct column at the end of a composite character like ❤️‍🩹 (mending heart; Unicode: `U+2764 U+FE0F U+200D U+1FA79`) which is comprised of more than one Unicode code point, if the caret is at the start of the composite character. Also returns the correct column with the caret at mid grapheme and for non-composite characters.
  func get_next_composite_character_column(line: int, column: int) -> int: pass

  ## Similar to `get_next_visible_line_offset_from`, but takes into account the line wrap indexes. In the returned vector, `x` is the line, `y` is the wrap index.
  func get_next_visible_line_index_offset_from(line: int, wrap_index: int, visible_amount: int) -> Vector2i: pass

  ## Returns the count to the next visible line from `line` to `line + visible_amount`. Can also count backwards. For example if a `TextEdit` has 5 lines with lines 2 and 3 hidden, calling this with `line = 1, visible_amount = 1` would return 3.
  func get_next_visible_line_offset_from(line: int, visible_amount: int) -> int: pass

  ## Returns the local position for the given `line` and `column`. If `x` or `y` of the returned vector equal `-1`, the position is outside of the viewable area of the control.
  func get_pos_at_line_column(line: int, column: int) -> Vector2i: pass

  ## Returns the correct column at the start of a composite character like ❤️‍🩹 (mending heart; Unicode: `U+2764 U+FE0F U+200D U+1FA79`) which is comprised of more than one Unicode code point, if the caret is at the end of the composite character. Also returns the correct column with the caret at mid grapheme and for non-composite characters.
  func get_previous_composite_character_column(line: int, column: int) -> int: pass

  ## Returns the local position and size for the grapheme at the given `line` and `column`. If `x` or `y` position of the returned rect equal `-1`, the position is outside of the viewable area of the control.
  func get_rect_at_line_column(line: int, column: int) -> Rect2i: pass

  ## Returns the last tagged saved version from `tag_saved_version`.
  func get_saved_version() -> int: pass

  ## Returns the scroll position for `wrap_index` of `line`.
  func get_scroll_pos_for_line(line: int, wrap_index: int = 0) -> float: pass

  ## Returns the text inside the selection of a caret, or all the carets if `caret_index` is its default value `-1`.
  func get_selected_text(caret_index: int = -1) -> String: pass

  ## Returns the caret index of the selection at the given `line` and `column`, or `-1` if there is none.
  func get_selection_at_line_column(line: int, column: int, include_edges: bool = true, only_selections: bool = true) -> int: pass

  ## Returns the original start column of the selection.
  func get_selection_column(caret_index: int = 0) -> int: pass

  ## Returns the selection begin column. Returns the caret column if there is no selection.
  func get_selection_from_column(caret_index: int = 0) -> int: pass

  ## Returns the selection begin line. Returns the caret line if there is no selection.
  func get_selection_from_line(caret_index: int = 0) -> int: pass

  ## Returns the original start line of the selection.
  func get_selection_line(caret_index: int = 0) -> int: pass

  ## Returns the current selection mode.
  func get_selection_mode() -> int: pass

  ## Returns the origin column of the selection. This is the opposite end from the caret.
  func get_selection_origin_column(caret_index: int = 0) -> int: pass

  ## Returns the origin line of the selection. This is the opposite end from the caret.
  func get_selection_origin_line(caret_index: int = 0) -> int: pass

  ## Returns the selection end column. Returns the caret column if there is no selection.
  func get_selection_to_column(caret_index: int = 0) -> int: pass

  ## Returns the selection end line. Returns the caret line if there is no selection.
  func get_selection_to_line(caret_index: int = 0) -> int: pass

  ## Returns the carets sorted by selection beginning from lowest line and column to highest (from top to bottom of text).
  func get_sorted_carets(include_ignored_carets: bool = false) -> PackedInt32Array: pass

  ## Returns the `TextEdit`'s tab size.
  func get_tab_size() -> int: pass

  ## Returns the total width of all gutters and internal padding.
  func get_total_gutter_width() -> int: pass

  ## Returns the total number of lines in the text. This includes wrapped lines and excludes folded lines. If `wrap_mode` is set to `LINE_WRAPPING_NONE` and no lines are folded (see `CodeEdit.is_line_folded`) then this is equivalent to `get_line_count`. See `get_visible_line_count_in_range` for a limited range of lines.
  func get_total_visible_line_count() -> int: pass

  ## Returns the `VScrollBar` of the `TextEdit`.
  func get_v_scroll_bar() -> VScrollBar: pass

  ## Returns the current version of the `TextEdit`. The version is a count of recorded operations by the undo/redo history.
  func get_version() -> int: pass

  ## Returns the number of lines that can visually fit, rounded down, based on this control's height.
  func get_visible_line_count() -> int: pass

  ## Returns the total number of lines between `from_line` and `to_line` (inclusive) in the text. This includes wrapped lines and excludes folded lines. If the range covers all lines it is equivalent to `get_total_visible_line_count`.
  func get_visible_line_count_in_range(from_line: int, to_line: int) -> int: pass

  ## Returns the word at `position` (in pixels).
  func get_word_at_pos(position: Vector2) -> String: pass

  ## Returns a `String` text with the word under the caret's location.
  func get_word_under_caret(caret_index: int = -1) -> String: pass

  ## Returns `true` if the user has text in the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME).
  func has_ime_text() -> bool: pass

  ## Returns `true` if a "redo" action is available.
  func has_redo() -> bool: pass

  ## Returns `true` if the user has selected text.
  func has_selection(caret_index: int = -1) -> bool: pass

  ## Returns `true` if an "undo" action is available.
  func has_undo() -> bool: pass

  ## Inserts a new line with `text` at `line`.
  func insert_line_at(line: int, text: String) -> void: pass

  ## Inserts the `text` at `line` and `column`.
  func insert_text(text: String, line: int, column: int, before_selection_begin: bool = true, before_selection_end: bool = false) -> void: pass

  ## Insert the specified text at the caret position.
  func insert_text_at_caret(text: String, caret_index: int = -1) -> void: pass

  ## Returns `true` if the caret of the selection is after the selection origin. This can be used to determine the direction of the selection.
  func is_caret_after_selection_origin(caret_index: int = 0) -> bool: pass

  ## Returns `true` if the caret is visible, `false` otherwise. A caret will be considered hidden if it is outside the scrollable area when scrolling is enabled.
  func is_caret_visible(caret_index: int = 0) -> bool: pass

  ## Returns `true` if the user is dragging their mouse for scrolling, selecting, or text dragging.
  func is_dragging_cursor() -> bool: pass

  ## Returns `true` if the gutter at the given index is clickable. See `set_gutter_clickable`.
  func is_gutter_clickable(gutter: int) -> bool: pass

  ## Returns `true` if the gutter at the given index is currently drawn. See `set_gutter_draw`.
  func is_gutter_drawn(gutter: int) -> bool: pass

  ## Returns `true` if the gutter at the given index is overwritable. See `set_gutter_overwritable`.
  func is_gutter_overwritable(gutter: int) -> bool: pass

  ## Returns `true` if a `begin_multicaret_edit` has been called and `end_multicaret_edit` has not yet been called.
  func is_in_mulitcaret_edit() -> bool: pass

  ## Returns `true` if the gutter at the given index on the given line is clickable. See `set_line_gutter_clickable`.
  func is_line_gutter_clickable(line: int, gutter: int) -> bool: pass

  ## Returns `true` if the given line is within the scope of the scrollable area of the viewport.
  func is_line_in_viewport(line: int) -> bool: pass

  ## Returns if the given line is wrapped.
  func is_line_wrapped(line: int) -> bool: pass

  ## Returns `true` if the menu is visible. Use this instead of `get_menu().visible` to improve performance (so the creation of the menu is avoided). See `get_menu`.
  func is_menu_visible() -> bool: pass

  ## Returns `true` if the mouse is over a selection. If `edges` is `true`, the edges are considered part of the selection.
  func is_mouse_over_selection(edges: bool, caret_index: int = -1) -> bool: pass

  ## Returns `true` if overtype mode is enabled. See `set_overtype_mode_enabled`.
  func is_overtype_mode_enabled() -> bool: pass

  ## Executes a given action as defined in the `MenuItems` enum.
  func menu_option(option: int) -> void: pass

  ## Merge the gutters from `from_line` into `to_line`. Only overwritable gutters will be copied. See `set_gutter_overwritable`.
  func merge_gutters(from_line: int, to_line: int) -> void: pass

  ## Merges any overlapping carets. Will favor the newest caret, or the caret with a selection.
  func merge_overlapping_carets() -> void: pass

  ## Returns `true` if the given `caret_index` should be ignored as part of a multicaret edit. See `begin_multicaret_edit` and `end_multicaret_edit`. Carets that should be ignored are ones that were part of removed text and will likely be merged at the end of the edit, or carets that were added during the edit.
  func multicaret_edit_ignore_caret(caret_index: int) -> bool: pass

  ## Paste at the current location. Can be overridden with `_paste`.
  func paste(caret_index: int = -1) -> void: pass

  ## Pastes the primary clipboard.
  func paste_primary_clipboard(caret_index: int = -1) -> void: pass

  ## Perform redo operation.
  func redo() -> void: pass

  ## Removes the given caret index.
  func remove_caret(caret: int) -> void: pass

  ## Removes the gutter at the given index.
  func remove_gutter(gutter: int) -> void: pass

  ## Removes the line of text at `line`. Carets on this line will attempt to match their previous visual x position.
  func remove_line_at(line: int, move_carets_down: bool = true) -> void: pass

  ## Removes all additional carets.
  func remove_secondary_carets() -> void: pass

  ## Removes text between the given positions.
  func remove_text(from_line: int, from_column: int, to_line: int, to_column: int) -> void: pass

  ## Perform a search inside the text. Search flags can be specified in the `SearchFlags` enum.
  func search(text: String, flags: int, from_line: int, from_column: int) -> Vector2i: pass

  ## Selects text from `origin_line` and `origin_column` to `caret_line` and `caret_column` for the given `caret_index`. This moves the selection origin and the caret. If the positions are the same, the selection will be deselected.
  func select(origin_line: int, origin_column: int, caret_line: int, caret_column: int, caret_index: int = 0) -> void: pass

  ## Select all the text.
  func select_all() -> void: pass

  ## Selects the word under the caret.
  func select_word_under_caret(caret_index: int = -1) -> void: pass

  ## Moves the caret to the specified `column` index.
  func set_caret_column(column: int, adjust_viewport: bool = true, caret_index: int = 0) -> void: pass

  ## Moves the caret to the specified `line` index. The caret column will be moved to the same visual position it was at the last time `set_caret_column` was called, or clamped to the end of the line.
  func set_caret_line(line: int, adjust_viewport: bool = true, can_be_hidden: bool = true, wrap_index: int = 0, caret_index: int = 0) -> void: pass

  ## If `true`, the mouse cursor will change to a pointing hand (`Control.CURSOR_POINTING_HAND`) when hovering over the gutter at the given index. See `is_gutter_clickable` and `set_line_gutter_clickable`.
  func set_gutter_clickable(gutter: int, clickable: bool) -> void: pass

  ## Set a custom draw callback for the gutter at the given index. `draw_callback` must take the following arguments: A line index `int`, a gutter index `int`, and an area `Rect2`. This callback only works when the gutter type is `GUTTER_TYPE_CUSTOM` (see `set_gutter_type`).
  func set_gutter_custom_draw(column: int, draw_callback: Callable) -> void: pass

  ## If `true`, the gutter at the given index is drawn. The gutter type (`set_gutter_type`) determines how it is drawn. See `is_gutter_drawn`.
  func set_gutter_draw(gutter: int, draw: bool) -> void: pass

  ## Sets the name of the gutter at the given index.
  func set_gutter_name(gutter: int, name: String) -> void: pass

  ## If `true`, the line data of the gutter at the given index can be overridden when using `merge_gutters`. See `is_gutter_overwritable`.
  func set_gutter_overwritable(gutter: int, overwritable: bool) -> void: pass

  ## Sets the type of gutter at the given index. Gutters can contain icons, text, or custom visuals.
  func set_gutter_type(gutter: int, type: int) -> void: pass

  ## Set the width of the gutter at the given index.
  func set_gutter_width(gutter: int, width: int) -> void: pass

  ## Sets the text for a specific `line`.
  func set_line(line: int, new_text: String) -> void: pass

  ## Positions the `wrap_index` of `line` at the center of the viewport.
  func set_line_as_center_visible(line: int, wrap_index: int = 0) -> void: pass

  ## Positions the `wrap_index` of `line` at the top of the viewport.
  func set_line_as_first_visible(line: int, wrap_index: int = 0) -> void: pass

  ## Positions the `wrap_index` of `line` at the bottom of the viewport.
  func set_line_as_last_visible(line: int, wrap_index: int = 0) -> void: pass

  ## Sets the custom background color of the given line. If transparent, this color is applied on top of the default background color (See [theme_item background_color]). If set to `Color(0, 0, 0, 0)`, no additional color is applied.
  func set_line_background_color(line: int, color: Color) -> void: pass

  ## If `clickable` is `true`, makes the `gutter` on the given `line` clickable. This is like `set_gutter_clickable`, but for a single line. If `is_gutter_clickable` is `true`, this will not have any effect. See `is_line_gutter_clickable` and `gutter_clicked`.
  func set_line_gutter_clickable(line: int, gutter: int, clickable: bool) -> void: pass

  ## Sets the icon for `gutter` on `line` to `icon`. This only works when the gutter type is `GUTTER_TYPE_ICON` (see `set_gutter_type`).
  func set_line_gutter_icon(line: int, gutter: int, icon: Texture2D) -> void: pass

  ## Sets the color for `gutter` on `line` to `color`.
  func set_line_gutter_item_color(line: int, gutter: int, color: Color) -> void: pass

  ## Sets the metadata for `gutter` on `line` to `metadata`.
  func set_line_gutter_metadata(line: int, gutter: int, metadata: Variant) -> void: pass

  ## Sets the text for `gutter` on `line` to `text`. This only works when the gutter type is `GUTTER_TYPE_STRING` (see `set_gutter_type`).
  func set_line_gutter_text(line: int, gutter: int, text: String) -> void: pass

  ## If `true`, enables overtype mode. In this mode, typing overrides existing text instead of inserting text. The [member ProjectSettings.input/ui_text_toggle_insert_mode] action toggles overtype mode. See `is_overtype_mode_enabled`.
  func set_overtype_mode_enabled(enabled: bool) -> void: pass

  ## Sets the search `flags`. This is used with `set_search_text` to highlight occurrences of the searched text. Search flags can be specified from the `SearchFlags` enum.
  func set_search_flags(flags: int) -> void: pass

  ## Sets the search text. See `set_search_flags`.
  func set_search_text(search_text: String) -> void: pass

  ## Sets the current selection mode.
  func set_selection_mode(mode: int) -> void: pass

  ## Sets the selection origin column to the `column` for the given `caret_index`. If the selection origin is moved to the caret position, the selection will deselect.
  func set_selection_origin_column(column: int, caret_index: int = 0) -> void: pass

  ## Sets the selection origin line to the `line` for the given `caret_index`. If the selection origin is moved to the caret position, the selection will deselect.
  func set_selection_origin_line(line: int, can_be_hidden: bool = true, wrap_index: int = -1, caret_index: int = 0) -> void: pass

  ## Sets the tab size for the `TextEdit` to use.
  func set_tab_size(size: int) -> void: pass

  ## Provide custom tooltip text. The callback method must take the following args: `hovered_word: String`.
  func set_tooltip_request_func(callback: Callable) -> void: pass

  ## Moves a selection and a caret for the next occurrence of the current selection. If there is no active selection, moves to the next occurrence of the word under caret.
  func skip_selection_for_next_occurrence() -> void: pass

  ## Starts an action, will end the current action if `action` is different.
  func start_action(action: int) -> void: pass

  ## Swaps the two lines. Carets will be swapped with the lines.
  func swap_lines(from_line: int, to_line: int) -> void: pass

  ## Tag the current version as saved.
  func tag_saved_version() -> void: pass

  ## Perform undo operation.
  func undo() -> void: pass

  ## Emitted when any caret changes position.
  signal caret_changed()

  ## Emitted when a gutter is added.
  signal gutter_added()

  ## Emitted when a gutter is clicked.
  signal gutter_clicked(line: int, gutter: int)

  ## Emitted when a gutter is removed.
  signal gutter_removed()

  ## Emitted immediately when the text changes.
  signal lines_edited_from(from_line: int, to_line: int)

  ## Emitted when the text changes.
  signal text_changed()

  ## Emitted when `clear` is called or `text` is set.
  signal text_set()

  ## If `wrap_mode` is set to `LINE_WRAPPING_BOUNDARY`, sets text wrapping mode.
  var autowrap_mode: int

  ## If `true` and `caret_mid_grapheme` is `false`, backspace deletes an entire composite character such as ❤️‍🩹, instead of deleting part of the composite character.
  var backspace_deletes_composite_character_enabled: bool

  ## If `true`, makes the caret blink.
  var caret_blink: bool

  ## The interval at which the caret blinks (in seconds).
  var caret_blink_interval: float

  ## If `true`, caret will be visible when `editable` is disabled.
  var caret_draw_when_editable_disabled: bool

  ## Allow moving caret, selecting and removing the individual composite character components.
  var caret_mid_grapheme: bool

  ## If `true`, a right-click moves the caret at the mouse position before displaying the context menu.
  var caret_move_on_right_click: bool

  ## If `true`, multiple carets are allowed. Left-clicking with `kbd`Alt[/kbd] adds a new caret. See `add_caret` and `get_caret_count`.
  var caret_multiple: bool

  ## Set the type of caret to draw.
  var caret_type: int

  ## If `true`, a right-click displays the context menu.
  var context_menu_enabled: bool

  ## The characters to consider as word delimiters if `use_custom_word_separators` is `true`. The characters should be defined without separation, for example `#_!`.
  var custom_word_separators: String

  ## If `true`, the selected text will be deselected when focus is lost.
  var deselect_on_focus_loss_enabled: bool

  ## If `true`, allow drag and drop of selected text. Text can still be dropped from other sources.
  var drag_and_drop_selection_enabled: bool

  ## If `true`, control characters are displayed.
  var draw_control_chars: bool

  ## If `true`, the "space" character will have a visible representation.
  var draw_spaces: bool

  ## If `true`, the "tab" character will have a visible representation.
  var draw_tabs: bool

  ## If `false`, existing text cannot be modified and new text cannot be added.
  var editable: bool

  ## If `true`, "Emoji and Symbols" menu is enabled.
  var emoji_menu_enabled: bool

  ## If `true`, copying or cutting without a selection is performed on all lines with a caret. Otherwise, copy and cut require a selection.
  var empty_selection_clipboard_enabled: bool

  ## Overrides `Control.focus_mode` on `TextEdit`. Defaults to `2`.
  var focus_mode: int

  ## If `true`, all occurrences of the selected text will be highlighted.
  var highlight_all_occurrences: bool

  ## If `true`, the line containing the cursor is highlighted.
  var highlight_current_line: bool

  ## If `true`, all wrapped lines are indented to the same amount as the unwrapped line.
  var indent_wrapped_lines: bool

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## If `false`, using middle mouse button to paste clipboard will be disabled.
  var middle_mouse_paste_enabled: bool

  ## If `true`, a minimap is shown, providing an outline of your source code. The minimap uses a fixed-width text size.
  var minimap_draw: bool

  ## The width, in pixels, of the minimap.
  var minimap_width: int

  ## Overrides `Control.mouse_default_cursor_shape` on `TextEdit`. Defaults to `1`.
  var mouse_default_cursor_shape: int

  ## Text shown when the `TextEdit` is empty. It is not the `TextEdit`'s default value (see `text`).
  var placeholder_text: String

  ## If `true`, `TextEdit` fits its minimum height to the number of visible lines instead of scrolling vertically. If a maximum height is set (for example via `Control.custom_maximum_size`) and content exceeds it, a vertical scrollbar is shown.
  var scroll_fit_content_height: bool

  ## If `true`, `TextEdit` fits its minimum width to the widest line instead of scrolling horizontally. If a maximum width is set (for example via `Control.custom_maximum_size`) and content exceeds it, a horizontal scrollbar is shown.
  var scroll_fit_content_width: bool

  ## If there is a horizontal scrollbar, this determines the current horizontal scroll value in pixels.
  var scroll_horizontal: int

  ## Allow scrolling past the last line into "virtual" space.
  var scroll_past_end_of_file: bool

  ## Scroll smoothly over the text rather than jumping to the next location.
  var scroll_smooth: bool

  ## Sets the scroll speed with the minimap or when `scroll_smooth` is enabled.
  var scroll_v_scroll_speed: float

  ## If there is a vertical scrollbar, this determines the current vertical scroll value in line numbers, starting at 0 for the top line.
  var scroll_vertical: float

  ## If `true`, text can be selected.
  var selecting_enabled: bool

  ## If `true`, enables the handles used for text selection. These handles are only visible on touchscreen and can be dragged to adjust the selected text range.
  var selection_handle_enabled: bool

  ## If `true`, shortcut keys for context menu items are enabled, even if the context menu is disabled.
  var shortcut_keys_enabled: bool

  ## Set BiDi algorithm override for the structured text.
  var structured_text_bidi_override: int

  ## Set additional options for BiDi override.
  var structured_text_bidi_override_options: Array

  ## The syntax highlighter to use.
  var syntax_highlighter: SyntaxHighlighter

  ## If `true`, [member ProjectSettings.input/ui_text_indent] input `Tab` character, otherwise it moves keyboard focus to the next `Control` in the scene.
  var tab_input_mode: bool

  ## String value of the `TextEdit`.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## If `false`, using `kbd`Ctrl + Left[/kbd] or `kbd`Ctrl + Right[/kbd] (`kbd`Cmd + Left[/kbd] or `kbd`Cmd + Right[/kbd] on macOS) bindings will use the behavior of `use_default_word_separators`. If `true`, it will also stop the caret if a character within `custom_word_separators` is detected. Useful for subword moving. This behavior also will be applied to the behavior of text selection.
  var use_custom_word_separators: bool

  ## If `false`, using `kbd`Ctrl + Left[/kbd] or `kbd`Ctrl + Right[/kbd] (`kbd`Cmd + Left[/kbd] or `kbd`Cmd + Right[/kbd] on macOS) bindings will stop moving caret only if a space or punctuation is detected. If `true`, it will also stop the caret if a character is part of `!"#$%&'()*+,-./:;<=>?@[\]^`{|}~`, the Unicode General Punctuation table, or the Unicode CJK Punctuation table. Useful for subword moving. This behavior also will be applied to the behavior of text selection.
  var use_default_word_separators: bool

  ## If `true`, the native virtual keyboard is enabled on platforms that support it.
  var virtual_keyboard_enabled: bool

  ## If `true`, the native virtual keyboard is shown on focus events on platforms that support it.
  var virtual_keyboard_show_on_focus: bool

  ## Sets the line wrapping mode to use.
  var wrap_mode: int

  ## Cuts (copies and clears) the selected text.
  const MENU_CUT = 0

  ## Copies the selected text.
  const MENU_COPY = 1

  ## Pastes the clipboard text over the selected text (or at the cursor's position).
  const MENU_PASTE = 2

  ## Erases the whole `TextEdit` text.
  const MENU_CLEAR = 3

  ## Selects the whole `TextEdit` text.
  const MENU_SELECT_ALL = 4

  ## Undoes the previous action.
  const MENU_UNDO = 5

  ## Redoes the previous action.
  const MENU_REDO = 6

  ## ID of "Text Writing Direction" submenu.
  const MENU_SUBMENU_TEXT_DIR = 7

  ## Sets text direction to inherited.
  const MENU_DIR_INHERITED = 8

  ## Sets text direction to automatic.
  const MENU_DIR_AUTO = 9

  ## Sets text direction to left-to-right.
  const MENU_DIR_LTR = 10

  ## Sets text direction to right-to-left.
  const MENU_DIR_RTL = 11

  ## Toggles control character display.
  const MENU_DISPLAY_UCC = 12

  ## ID of "Insert Control Character" submenu.
  const MENU_SUBMENU_INSERT_UCC = 13

  ## Inserts left-to-right mark (LRM) character.
  const MENU_INSERT_LRM = 14

  ## Inserts right-to-left mark (RLM) character.
  const MENU_INSERT_RLM = 15

  ## Inserts start of left-to-right embedding (LRE) character.
  const MENU_INSERT_LRE = 16

  ## Inserts start of right-to-left embedding (RLE) character.
  const MENU_INSERT_RLE = 17

  ## Inserts start of left-to-right override (LRO) character.
  const MENU_INSERT_LRO = 18

  ## Inserts start of right-to-left override (RLO) character.
  const MENU_INSERT_RLO = 19

  ## Inserts pop direction formatting (PDF) character.
  const MENU_INSERT_PDF = 20

  ## Inserts Arabic letter mark (ALM) character.
  const MENU_INSERT_ALM = 21

  ## Inserts left-to-right isolate (LRI) character.
  const MENU_INSERT_LRI = 22

  ## Inserts right-to-left isolate (RLI) character.
  const MENU_INSERT_RLI = 23

  ## Inserts first strong isolate (FSI) character.
  const MENU_INSERT_FSI = 24

  ## Inserts pop direction isolate (PDI) character.
  const MENU_INSERT_PDI = 25

  ## Inserts zero width joiner (ZWJ) character.
  const MENU_INSERT_ZWJ = 26

  ## Inserts zero width non-joiner (ZWNJ) character.
  const MENU_INSERT_ZWNJ = 27

  ## Inserts word joiner (WJ) character.
  const MENU_INSERT_WJ = 28

  ## Inserts soft hyphen (SHY) character.
  const MENU_INSERT_SHY = 29

  ## Opens system emoji and symbol picker.
  const MENU_EMOJI_AND_SYMBOL = 30

  ## Represents the size of the `MenuItems` enum.
  const MENU_MAX = 31

  ## No current action.
  const ACTION_NONE = 0

  ## A typing action.
  const ACTION_TYPING = 1

  ## A backwards delete action.
  const ACTION_BACKSPACE = 2

  ## A forward delete action.
  const ACTION_DELETE = 3

  ## Match case when searching.
  const SEARCH_MATCH_CASE = 1

  ## Match whole words when searching.
  const SEARCH_WHOLE_WORDS = 2

  ## Search from end to beginning.
  const SEARCH_BACKWARDS = 4

  ## Vertical line caret.
  const CARET_TYPE_LINE = 0

  ## Block caret.
  const CARET_TYPE_BLOCK = 1

  ## Not selecting.
  const SELECTION_MODE_NONE = 0

  ## Select as if `shift` is pressed.
  const SELECTION_MODE_SHIFT = 1

  ## Select single characters as if the user single clicked.
  const SELECTION_MODE_POINTER = 2

  ## Select whole words as if the user double clicked.
  const SELECTION_MODE_WORD = 3

  ## Select whole lines as if the user triple clicked.
  const SELECTION_MODE_LINE = 4

  ## Line wrapping is disabled.
  const LINE_WRAPPING_NONE = 0

  ## Line wrapping occurs at the control boundary, beyond what would normally be visible.
  const LINE_WRAPPING_BOUNDARY = 1

  ## When a gutter is set to string using `set_gutter_type`, it is used to contain text set via the `set_line_gutter_text` method.
  const GUTTER_TYPE_STRING = 0

  ## When a gutter is set to icon using `set_gutter_type`, it is used to contain an icon set via the `set_line_gutter_icon` method.
  const GUTTER_TYPE_ICON = 1

  ## When a gutter is set to custom using `set_gutter_type`, it is used to contain custom visuals controlled by a callback method set via the `set_gutter_custom_draw` method.
  const GUTTER_TYPE_CUSTOM = 2
