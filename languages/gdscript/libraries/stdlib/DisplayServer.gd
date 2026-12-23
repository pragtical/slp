## A server interface for low-level window management.
class DisplayServer extends Object:

  ## Creates a new, empty accessibility element resource.
  func accessibility_create_element(window_id: int, role: int) -> RID: pass

  ## Creates a new, empty accessibility sub-element resource. Sub-elements can be used to provide accessibility information for objects which are not `Node`s, such as list items, table cells, or menu items. Sub-elements are freed automatically when the parent element is freed, or can be freed early using the `accessibility_free_element` method.
  func accessibility_create_sub_element(parent_rid: RID, role: int, insert_pos: int = -1) -> RID: pass

  ## Creates a new, empty accessibility sub-element from the shaped text buffer. Sub-elements are freed automatically when the parent element is freed, or can be freed early using the `accessibility_free_element` method.
  func accessibility_create_sub_text_edit_elements(parent_rid: RID, shaped_text: RID, min_height: float, insert_pos: int = -1, is_last_line: bool = false) -> RID: pass

  ## Returns the metadata of the accessibility element `id`.
  func accessibility_element_get_meta(id: RID) -> Variant: pass

  ## Sets the metadata of the accessibility element `id` to `meta`.
  func accessibility_element_set_meta(id: RID, meta: Variant) -> void: pass

  ## Frees the accessibility element `id` created by `accessibility_create_element`, `accessibility_create_sub_element`, or `accessibility_create_sub_text_edit_elements`.
  func accessibility_free_element(id: RID) -> void: pass

  ## Returns the main accessibility element of the OS native window.
  func accessibility_get_window_root(window_id: int) -> RID: pass

  ## Returns `true` if `id` is a valid accessibility element.
  func accessibility_has_element(id: RID) -> bool: pass

  ## Returns `1` if a screen reader, Braille display or other assistive app is active, `0` otherwise. Returns `-1` if status is unknown.
  func accessibility_screen_reader_active() -> int: pass

  ## Sets the window focused state for assistive apps.
  func accessibility_set_window_focused(window_id: int, focused: bool) -> void: pass

  ## Sets window outer (with decorations) and inner (without decorations) bounds for assistive apps.
  func accessibility_set_window_rect(window_id: int, rect_out: Rect2, rect_in: Rect2) -> void: pass

  ## Returns `1` if a high-contrast user interface theme should be used, `0` otherwise. Returns `-1` if status is unknown.
  func accessibility_should_increase_contrast() -> int: pass

  ## Returns `1` if flashing, blinking, and other moving content that can cause seizures in users with photosensitive epilepsy should be disabled, `0` otherwise. Returns `-1` if status is unknown.
  func accessibility_should_reduce_animation() -> int: pass

  ## Returns `1` if background images, transparency, and other features that can reduce the contrast between the foreground and background should be disabled, `0` otherwise. Returns `-1` if status is unknown.
  func accessibility_should_reduce_transparency() -> int: pass

  ## Adds a callback for the accessibility action (action which can be performed by using a special screen reader command or buttons on the Braille display), and marks this action as supported. The action callback receives one `Variant` argument, which value depends on action type.
  func accessibility_update_add_action(id: RID, action: int, callable: Callable) -> void: pass

  ## Adds a child accessibility element.
  func accessibility_update_add_child(id: RID, child_id: RID) -> void: pass

  ## Adds support for a custom accessibility action. `action_id` is passed as an argument to the callback of `ACTION_CUSTOM` action.
  func accessibility_update_add_custom_action(id: RID, action_id: int, action_description: String) -> void: pass

  ## Adds an element that is controlled by this element.
  func accessibility_update_add_related_controls(id: RID, related_id: RID) -> void: pass

  ## Adds an element that describes this element.
  func accessibility_update_add_related_described_by(id: RID, related_id: RID) -> void: pass

  ## Adds an element that details this element.
  func accessibility_update_add_related_details(id: RID, related_id: RID) -> void: pass

  ## Adds an element that this element flow into.
  func accessibility_update_add_related_flow_to(id: RID, related_id: RID) -> void: pass

  ## Adds an element that labels this element.
  func accessibility_update_add_related_labeled_by(id: RID, related_id: RID) -> void: pass

  ## Adds an element that is part of the same radio group.
  func accessibility_update_add_related_radio_group(id: RID, related_id: RID) -> void: pass

  ## Adds an element that is an active descendant of this element.
  func accessibility_update_set_active_descendant(id: RID, other_id: RID) -> void: pass

  ## Sets element background color.
  func accessibility_update_set_background_color(id: RID, color: Color) -> void: pass

  ## Sets element bounding box, relative to the node position.
  func accessibility_update_set_bounds(id: RID, rect: Rect2) -> void: pass

  ## Sets element checked state.
  func accessibility_update_set_checked(id: RID, checekd: bool) -> void: pass

  ## Sets element class name.
  func accessibility_update_set_classname(id: RID, classname: String) -> void: pass

  ## Sets element color value.
  func accessibility_update_set_color_value(id: RID, color: Color) -> void: pass

  ## Sets element accessibility description.
  func accessibility_update_set_description(id: RID, description: String) -> void: pass

  ## Sets an element which contains an error message for this element.
  func accessibility_update_set_error_message(id: RID, other_id: RID) -> void: pass

  ## Sets element accessibility extra information added to the element name.
  func accessibility_update_set_extra_info(id: RID, name: String) -> void: pass

  ## Sets element flag.
  func accessibility_update_set_flag(id: RID, flag: int, value: bool) -> void: pass

  ## Sets currently focused element.
  func accessibility_update_set_focus(id: RID) -> void: pass

  ## Sets element foreground color.
  func accessibility_update_set_foreground_color(id: RID, color: Color) -> void: pass

  ## Sets target element for the link.
  func accessibility_update_set_in_page_link_target(id: RID, other_id: RID) -> void: pass

  ## Sets element text language.
  func accessibility_update_set_language(id: RID, language: String) -> void: pass

  ## Sets number of items in the list.
  func accessibility_update_set_list_item_count(id: RID, size: int) -> void: pass

  ## Sets list/tree item expanded status.
  func accessibility_update_set_list_item_expanded(id: RID, expanded: bool) -> void: pass

  ## Sets the position of the element in the list.
  func accessibility_update_set_list_item_index(id: RID, index: int) -> void: pass

  ## Sets the hierarchical level of the element in the list.
  func accessibility_update_set_list_item_level(id: RID, level: int) -> void: pass

  ## Sets list/tree item selected status.
  func accessibility_update_set_list_item_selected(id: RID, selected: bool) -> void: pass

  ## Sets the orientation of the list elements.
  func accessibility_update_set_list_orientation(id: RID, vertical: bool) -> void: pass

  ## Sets the priority of the live region updates.
  func accessibility_update_set_live(id: RID, live: int) -> void: pass

  ## Sets the element to be a member of the group.
  func accessibility_update_set_member_of(id: RID, group_id: RID) -> void: pass

  ## Sets element accessibility name.
  func accessibility_update_set_name(id: RID, name: String) -> void: pass

  ## Sets next element on the line.
  func accessibility_update_set_next_on_line(id: RID, other_id: RID) -> void: pass

  ## Sets numeric value jump.
  func accessibility_update_set_num_jump(id: RID, jump: float) -> void: pass

  ## Sets numeric value range.
  func accessibility_update_set_num_range(id: RID, min: float, max: float) -> void: pass

  ## Sets numeric value step.
  func accessibility_update_set_num_step(id: RID, step: float) -> void: pass

  ## Sets numeric value.
  func accessibility_update_set_num_value(id: RID, position: float) -> void: pass

  ## Sets placeholder text.
  func accessibility_update_set_placeholder(id: RID, placeholder: String) -> void: pass

  ## Sets popup type for popup buttons.
  func accessibility_update_set_popup_type(id: RID, popup: int) -> void: pass

  ## Sets previous element on the line.
  func accessibility_update_set_previous_on_line(id: RID, other_id: RID) -> void: pass

  ## Sets element accessibility role.
  func accessibility_update_set_role(id: RID, role: int) -> void: pass

  ## Sets element accessibility role description text.
  func accessibility_update_set_role_description(id: RID, description: String) -> void: pass

  ## Sets scroll bar x position.
  func accessibility_update_set_scroll_x(id: RID, position: float) -> void: pass

  ## Sets scroll bar x range.
  func accessibility_update_set_scroll_x_range(id: RID, min: float, max: float) -> void: pass

  ## Sets scroll bar y position.
  func accessibility_update_set_scroll_y(id: RID, position: float) -> void: pass

  ## Sets scroll bar y range.
  func accessibility_update_set_scroll_y_range(id: RID, min: float, max: float) -> void: pass

  ## Sets the list of keyboard shortcuts used by element.
  func accessibility_update_set_shortcut(id: RID, shortcut: String) -> void: pass

  ## Sets human-readable description of the current checked state.
  func accessibility_update_set_state_description(id: RID, description: String) -> void: pass

  ## Sets cell position in the table.
  func accessibility_update_set_table_cell_position(id: RID, row_index: int, column_index: int) -> void: pass

  ## Sets cell row/column span.
  func accessibility_update_set_table_cell_span(id: RID, row_span: int, column_span: int) -> void: pass

  ## Sets number of columns in the table.
  func accessibility_update_set_table_column_count(id: RID, count: int) -> void: pass

  ## Sets position of the column.
  func accessibility_update_set_table_column_index(id: RID, index: int) -> void: pass

  ## Sets number of rows in the table.
  func accessibility_update_set_table_row_count(id: RID, count: int) -> void: pass

  ## Sets position of the row in the table.
  func accessibility_update_set_table_row_index(id: RID, index: int) -> void: pass

  ## Sets element text alignment.
  func accessibility_update_set_text_align(id: RID, align: int) -> void: pass

  ## Sets text underline/overline/strikethrough.
  func accessibility_update_set_text_decorations(id: RID, underline: bool, strikethrough: bool, overline: bool) -> void: pass

  ## Sets text orientation.
  func accessibility_update_set_text_orientation(id: RID, vertical: bool) -> void: pass

  ## Sets text selection to the text field. `text_start_id` and `text_end_id` should be elements created by `accessibility_create_sub_text_edit_elements`. Character offsets are relative to the corresponding element.
  func accessibility_update_set_text_selection(id: RID, text_start_id: RID, start_char: int, text_end_id: RID, end_char: int) -> void: pass

  ## Sets tooltip text.
  func accessibility_update_set_tooltip(id: RID, tooltip: String) -> void: pass

  ## Sets element 2D transform.
  func accessibility_update_set_transform(id: RID, transform: Transform2D) -> void: pass

  ## Sets link URL.
  func accessibility_update_set_url(id: RID, url: String) -> void: pass

  ## Sets element text value.
  func accessibility_update_set_value(id: RID, value: String) -> void: pass

  ## Plays the beep sound from the operative system, if possible. Because it comes from the OS, the beep sound will be audible even if the application is muted. It may also be disabled for the entire OS by the user.
  func beep() -> void: pass

  ## Returns the user's clipboard as a string if possible.
  func clipboard_get() -> String: pass

  ## Returns the user's clipboard as an image if possible.
  func clipboard_get_image() -> Image: pass

  ## Returns the user's [url=https://unix.stackexchange.com/questions/139191/whats-the-difference-between-primary-selection-and-clipboard-buffer]primary[/url] clipboard as a string if possible. This is the clipboard that is set when the user selects text in any application, rather than when pressing `kbd`Ctrl + C[/kbd]. The clipboard data can then be pasted by clicking the middle mouse button in any application that supports the primary clipboard mechanism.
  func clipboard_get_primary() -> String: pass

  ## Returns `true` if there is a text content on the user's clipboard.
  func clipboard_has() -> bool: pass

  ## Returns `true` if there is an image content on the user's clipboard.
  func clipboard_has_image() -> bool: pass

  ## Sets the user's clipboard content to the given string.
  func clipboard_set(clipboard: String) -> void: pass

  ## Sets the user's clipboard content to the given image.
  func clipboard_set_image(image: Image) -> void: pass

  ## Sets the user's [url=https://unix.stackexchange.com/questions/139191/whats-the-difference-between-primary-selection-and-clipboard-buffer]primary[/url] clipboard content to the given string. This is the clipboard that is set when the user selects text in any application, rather than when pressing `kbd`Ctrl + C[/kbd]. The clipboard data can then be pasted by clicking the middle mouse button in any application that supports the primary clipboard mechanism.
  func clipboard_set_primary(clipboard_primary: String) -> void: pass

  ## Displays OS native color picker.
  func color_picker(callback: Callable) -> bool: pass

  ## Creates a new application status indicator with the specified icon, tooltip, and activation callback.
  func create_status_indicator(icon: Texture2D, tooltip: String, callback: Callable) -> int: pass

  ## Returns the default mouse cursor shape set by `cursor_set_shape`.
  func cursor_get_shape() -> int: pass

  ## Sets a custom mouse cursor image for the given `shape`. This means the user's operating system and mouse cursor theme will no longer influence the mouse cursor's appearance.
  func cursor_set_custom_image(cursor: Resource, shape: int = 0, hotspot: Vector2 = Vector2(0, 0)) -> void: pass

  ## Sets the default mouse cursor shape. The cursor's appearance will vary depending on the user's operating system and mouse cursor theme. See also `cursor_get_shape` and `cursor_set_custom_image`.
  func cursor_set_shape(shape: int) -> void: pass

  ## Removes the application status indicator.
  func delete_status_indicator(id: int) -> void: pass

  ## Shows a text input dialog which uses the operating system's native look-and-feel. `callback` should accept a single `String` parameter which contains the text field's contents.
  func dialog_input_text(title: String, description: String, existing_text: String, callback: Callable) -> int: pass

  ## Shows a text dialog which uses the operating system's native look-and-feel. `callback` should accept a single `int` parameter which corresponds to the index of the pressed button.
  func dialog_show(title: String, description: String, buttons: PackedStringArray, callback: Callable) -> int: pass

  ## Allows the `process_id` PID to steal focus from this window. In other words, this disables the operating system's focus stealing protection for the specified PID.
  func enable_for_stealing_focus(process_id: int) -> void: pass

  ## Displays OS native dialog for selecting files or directories in the file system.
  func file_dialog_show(title: String, current_directory: String, filename: String, show_hidden: bool, mode: int, filters: PackedStringArray, callback: Callable, parent_window_id: int = 0) -> int: pass

  ## Displays OS native dialog for selecting files or directories in the file system with additional user selectable options.
  func file_dialog_with_options_show(title: String, current_directory: String, root: String, filename: String, show_hidden: bool, mode: int, filters: PackedStringArray, options: Dictionary[], callback: Callable, parent_window_id: int = 0) -> int: pass

  ## Forces window manager processing while ignoring all `InputEvent`s. See also `process_events`.
  func force_process_and_drop_events() -> void: pass

  ## Returns OS theme accent color. Returns `Color(0, 0, 0, 0)`, if accent color is unknown.
  func get_accent_color() -> Color: pass

  ## Returns the OS theme base color (default control background). Returns `Color(0, 0, 0, 0)` if the base color is unknown.
  func get_base_color() -> Color: pass

  ## Returns an `Array` of `Rect2`, each of which is the bounding rectangle for a display cutout or notch. These are non-functional areas on edge-to-edge screens used by cameras and sensors. Returns an empty array if the device does not have cutouts. See also `get_display_safe_area`.
  func get_display_cutouts(screen: int = -1) -> Rect2[]: pass

  ## Returns the unobscured area of the display where interactive controls should be rendered. See also `get_display_cutouts`.
  func get_display_safe_area(screen: int = -1) -> Rect2i: pass

  ## Returns the index of the screen containing the window with the keyboard focus, or the primary screen if there's no focused window.
  func get_keyboard_focus_screen() -> int: pass

  ## Returns the name of the `DisplayServer` currently in use. Most operating systems only have a single `DisplayServer`, but Linux has access to more than one `DisplayServer` (currently X11 and Wayland).
  func get_name() -> String: pass

  ## Returns the index of the primary screen.
  func get_primary_screen() -> int: pass

  ## Returns the number of displays available.
  func get_screen_count() -> int: pass

  ## Returns the index of the screen that overlaps the most with the given rectangle. Returns `INVALID_SCREEN` if the rectangle doesn't overlap with any screen or has no area.
  func get_screen_from_rect(rect: Rect2) -> int: pass

  ## Returns `true` if positions of OK and Cancel buttons are swapped in dialogs. This is enabled by default on Windows to follow interface conventions, and be toggled by changing [member ProjectSettings.gui/common/swap_cancel_ok].
  func get_swap_cancel_ok() -> bool: pass

  ## Returns the ID of the window at the specified screen `position` (in pixels). On multi-monitor setups, the screen position is relative to the virtual desktop area. On multi-monitor setups with different screen resolutions or orientations, the origin may be located outside any display like this:
  func get_window_at_screen_position(position: Vector2i) -> int: pass

  ## Returns the list of Godot window IDs belonging to this process.
  func get_window_list() -> PackedInt32Array: pass

  ## Adds a new checkable item with text `label` to the global menu with ID `menu_root`.
  func global_menu_add_check_item(menu_root: String, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new checkable item with text `label` and icon `icon` to the global menu with ID `menu_root`.
  func global_menu_add_icon_check_item(menu_root: String, icon: Texture2D, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new item with text `label` and icon `icon` to the global menu with ID `menu_root`.
  func global_menu_add_icon_item(menu_root: String, icon: Texture2D, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new radio-checkable item with text `label` and icon `icon` to the global menu with ID `menu_root`.
  func global_menu_add_icon_radio_check_item(menu_root: String, icon: Texture2D, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new item with text `label` to the global menu with ID `menu_root`.
  func global_menu_add_item(menu_root: String, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new item with text `label` to the global menu with ID `menu_root`.
  func global_menu_add_multistate_item(menu_root: String, label: String, max_states: int, default_state: int, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new radio-checkable item with text `label` to the global menu with ID `menu_root`.
  func global_menu_add_radio_check_item(menu_root: String, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a separator between items to the global menu with ID `menu_root`. Separators also occupy an index.
  func global_menu_add_separator(menu_root: String, index: int = -1) -> int: pass

  ## Adds an item that will act as a submenu of the global menu `menu_root`. The `submenu` argument is the ID of the global menu root that will be shown when the item is clicked.
  func global_menu_add_submenu_item(menu_root: String, label: String, submenu: String, index: int = -1) -> int: pass

  ## Removes all items from the global menu with ID `menu_root`.
  func global_menu_clear(menu_root: String) -> void: pass

  ## Returns the accelerator of the item at index `idx`. Accelerators are special combinations of keys that activate the item, no matter which control is focused.
  func global_menu_get_item_accelerator(menu_root: String, idx: int) -> int: pass

  ## Returns the callback of the item at index `idx`.
  func global_menu_get_item_callback(menu_root: String, idx: int) -> Callable: pass

  ## Returns number of items in the global menu with ID `menu_root`.
  func global_menu_get_item_count(menu_root: String) -> int: pass

  ## Returns the icon of the item at index `idx`.
  func global_menu_get_item_icon(menu_root: String, idx: int) -> Texture2D: pass

  ## Returns the horizontal offset of the item at the given `idx`.
  func global_menu_get_item_indentation_level(menu_root: String, idx: int) -> int: pass

  ## Returns the index of the item with the specified `tag`. Indices are automatically assigned to each item by the engine, and cannot be set manually.
  func global_menu_get_item_index_from_tag(menu_root: String, tag: Variant) -> int: pass

  ## Returns the index of the item with the specified `text`. Indices are automatically assigned to each item by the engine, and cannot be set manually.
  func global_menu_get_item_index_from_text(menu_root: String, text: String) -> int: pass

  ## Returns the callback of the item accelerator at index `idx`.
  func global_menu_get_item_key_callback(menu_root: String, idx: int) -> Callable: pass

  ## Returns number of states of a multistate item. See `global_menu_add_multistate_item` for details.
  func global_menu_get_item_max_states(menu_root: String, idx: int) -> int: pass

  ## Returns the state of a multistate item. See `global_menu_add_multistate_item` for details.
  func global_menu_get_item_state(menu_root: String, idx: int) -> int: pass

  ## Returns the submenu ID of the item at index `idx`. See `global_menu_add_submenu_item` for more info on how to add a submenu.
  func global_menu_get_item_submenu(menu_root: String, idx: int) -> String: pass

  ## Returns the metadata of the specified item, which might be of any type. You can set it with `global_menu_set_item_tag`, which provides a simple way of assigning context data to items.
  func global_menu_get_item_tag(menu_root: String, idx: int) -> Variant: pass

  ## Returns the text of the item at index `idx`.
  func global_menu_get_item_text(menu_root: String, idx: int) -> String: pass

  ## Returns the tooltip associated with the specified index `idx`.
  func global_menu_get_item_tooltip(menu_root: String, idx: int) -> String: pass

  ## Returns Dictionary of supported system menu IDs and names.
  func global_menu_get_system_menu_roots() -> Dictionary: pass

  ## Returns `true` if the item at index `idx` is checkable in some way, i.e. if it has a checkbox or radio button.
  func global_menu_is_item_checkable(menu_root: String, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is checked.
  func global_menu_is_item_checked(menu_root: String, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is disabled. When it is disabled it can't be selected, or its action invoked.
  func global_menu_is_item_disabled(menu_root: String, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is hidden.
  func global_menu_is_item_hidden(menu_root: String, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` has radio button-style checkability.
  func global_menu_is_item_radio_checkable(menu_root: String, idx: int) -> bool: pass

  ## Removes the item at index `idx` from the global menu `menu_root`.
  func global_menu_remove_item(menu_root: String, idx: int) -> void: pass

  ## Sets the accelerator of the item at index `idx`. `keycode` can be a single `Key`, or a combination of `KeyModifierMask`s and `Key`s using bitwise OR such as `KEY_MASK_CTRL | KEY_A` (`kbd`Ctrl + A[/kbd]).
  func global_menu_set_item_accelerator(menu_root: String, idx: int, keycode: int) -> void: pass

  ## Sets the callback of the item at index `idx`. Callback is emitted when an item is pressed.
  func global_menu_set_item_callback(menu_root: String, idx: int, callback: Callable) -> void: pass

  ## Sets whether the item at index `idx` has a checkbox. If `false`, sets the type of the item to plain text.
  func global_menu_set_item_checkable(menu_root: String, idx: int, checkable: bool) -> void: pass

  ## Sets the checkstate status of the item at index `idx`.
  func global_menu_set_item_checked(menu_root: String, idx: int, checked: bool) -> void: pass

  ## Enables/disables the item at index `idx`. When it is disabled, it can't be selected and its action can't be invoked.
  func global_menu_set_item_disabled(menu_root: String, idx: int, disabled: bool) -> void: pass

  ## Hides/shows the item at index `idx`. When it is hidden, an item does not appear in a menu and its action cannot be invoked.
  func global_menu_set_item_hidden(menu_root: String, idx: int, hidden: bool) -> void: pass

  ## Sets the callback of the item at index `idx`. The callback is emitted when an item is hovered.
  func global_menu_set_item_hover_callbacks(menu_root: String, idx: int, callback: Callable) -> void: pass

  ## Replaces the `Texture2D` icon of the specified `idx`.
  func global_menu_set_item_icon(menu_root: String, idx: int, icon: Texture2D) -> void: pass

  ## Sets the horizontal offset of the item at the given `idx`.
  func global_menu_set_item_indentation_level(menu_root: String, idx: int, level: int) -> void: pass

  ## Sets the callback of the item at index `idx`. Callback is emitted when its accelerator is activated.
  func global_menu_set_item_key_callback(menu_root: String, idx: int, key_callback: Callable) -> void: pass

  ## Sets number of state of a multistate item. See `global_menu_add_multistate_item` for details.
  func global_menu_set_item_max_states(menu_root: String, idx: int, max_states: int) -> void: pass

  ## Sets the type of the item at the specified index `idx` to radio button. If `false`, sets the type of the item to plain text.
  func global_menu_set_item_radio_checkable(menu_root: String, idx: int, checkable: bool) -> void: pass

  ## Sets the state of a multistate item. See `global_menu_add_multistate_item` for details.
  func global_menu_set_item_state(menu_root: String, idx: int, state: int) -> void: pass

  ## Sets the submenu of the item at index `idx`. The submenu is the ID of a global menu root that would be shown when the item is clicked.
  func global_menu_set_item_submenu(menu_root: String, idx: int, submenu: String) -> void: pass

  ## Sets the metadata of an item, which may be of any type. You can later get it with `global_menu_get_item_tag`, which provides a simple way of assigning context data to items.
  func global_menu_set_item_tag(menu_root: String, idx: int, tag: Variant) -> void: pass

  ## Sets the text of the item at index `idx`.
  func global_menu_set_item_text(menu_root: String, idx: int, text: String) -> void: pass

  ## Sets the `String` tooltip of the item at the specified index `idx`.
  func global_menu_set_item_tooltip(menu_root: String, idx: int, tooltip: String) -> void: pass

  ## Registers callables to emit when the menu is respectively about to show or closed. Callback methods should have zero arguments.
  func global_menu_set_popup_callbacks(menu_root: String, open_callback: Callable, close_callback: Callable) -> void: pass

  ## Returns `true` if any additional outputs have been registered via `register_additional_output`.
  func has_additional_outputs() -> bool: pass

  ## Returns `true` if the specified `feature` is supported by the current `DisplayServer`, `false` otherwise.
  func has_feature(feature: int) -> bool: pass

  ## Returns `true` if a hardware keyboard is connected.
  func has_hardware_keyboard() -> bool: pass

  ## Sets native help system search callbacks.
  func help_set_search_callbacks(search_callback: Callable, action_callback: Callable) -> void: pass

  ## Hides the toast notification with `id` returned by `send_toast_notification`.
  func hide_toast_notification(id: int) -> void: pass

  ## Returns the text selection in the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] composition string, with the `Vector2i`'s `x` component being the caret position and `y` being the length of the selection.
  func ime_get_selection() -> Vector2i: pass

  ## Returns the composition string contained within the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] window.
  func ime_get_text() -> String: pass

  ## Returns `true` if OS is using dark mode.
  func is_dark_mode() -> bool: pass

  ## Returns `true` if OS supports dark mode.
  func is_dark_mode_supported() -> bool: pass

  ## Returns `true` if the application is in picture-in-picture mode.
  func is_in_pip_mode(window_id: int = 0) -> bool: pass

  ## Returns `true` if touch events are available (Android or iOS), the capability is detected on the Web platform or if [member ProjectSettings.input_devices/pointing/emulate_touch_from_mouse] is `true`.
  func is_touchscreen_available() -> bool: pass

  ## Returns `true` if the window background can be made transparent. This method returns `false` if [member ProjectSettings.display/window/per_pixel_transparency/allowed] is set to `false`, or if transparency is not supported by the renderer or OS compositor.
  func is_window_transparency_available() -> bool: pass

  ## Returns active keyboard layout index.
  func keyboard_get_current_layout() -> int: pass

  ## Converts a physical (US QWERTY) `keycode` to one in the active keyboard layout.
  func keyboard_get_keycode_from_physical(keycode: int) -> int: pass

  ## Converts a physical (US QWERTY) `keycode` to localized label printed on the key in the active keyboard layout.
  func keyboard_get_label_from_physical(keycode: int) -> int: pass

  ## Returns the number of keyboard layouts.
  func keyboard_get_layout_count() -> int: pass

  ## Returns the ISO-639/BCP-47 language code of the keyboard layout at position `index`.
  func keyboard_get_layout_language(index: int) -> String: pass

  ## Returns the localized name of the keyboard layout at position `index`.
  func keyboard_get_layout_name(index: int) -> String: pass

  ## Sets the active keyboard layout.
  func keyboard_set_current_layout(index: int) -> void: pass

  ## Returns the current state of mouse buttons (whether each button is pressed) as a bitmask. If multiple mouse buttons are pressed at the same time, the bits are added together. Equivalent to `Input.get_mouse_button_mask`.
  func mouse_get_button_state() -> int: pass

  ## Returns the current mouse mode. See also `mouse_set_mode`.
  func mouse_get_mode() -> int: pass

  ## Returns the mouse cursor's current position in screen coordinates.
  func mouse_get_position() -> Vector2i: pass

  ## Sets the current mouse mode. See also `mouse_get_mode`.
  func mouse_set_mode(mouse_mode: int) -> void: pass

  ## Enters picture-in-picture mode.
  func pip_mode_enter(window_id: int = 0) -> void: pass

  ## Specifies the aspect ratio for picture-in-picture mode.
  func pip_mode_set_aspect_ratio(numerator: int, denominator: int, window_id: int = 0) -> void: pass

  ## Specifies whether picture-in-picture mode should be entered automatically when the application goes in the background.
  func pip_mode_set_auto_enter_on_background(auto_enter_on_background: bool, window_id: int = 0) -> void: pass

  ## Perform window manager processing, including input flushing. See also `force_process_and_drop_events`, `Input.flush_buffered_events` and `Input.use_accumulated_input`.
  func process_events() -> void: pass

  ## Registers an `Object` which represents an additional output that will be rendered too, beyond normal windows. The `Object` is only used as an identifier, which can be later passed to `unregister_additional_output`.
  func register_additional_output(object: Object) -> void: pass

  ## Returns the dots per inch density of the specified screen. Returns platform specific default value if `screen` is invalid.
  func screen_get_dpi(screen: int = -1) -> int: pass

  ## Returns the angle of the hinge on the `screen`, in radians. Returns `0.0` if `screen` is invalid or device has no hinge.
  func screen_get_hinge_angle(screen: int = -1) -> float: pass

  ## Returns the status of the hinge on the `screen`. Returns `SCREEN_HINGE_STATUS_UNKNOWN` if `screen` is invalid or device has no hinge.
  func screen_get_hinge_state(screen: int = -1) -> int: pass

  ## Returns a screenshot of the `screen`. Returns `null` if `screen` is invalid or the `DisplayServer` fails to capture screenshot.
  func screen_get_image(screen: int = -1) -> Image: pass

  ## Returns a screenshot of the screen region defined by `rect`. Returns `null` if `rect` is outside screen bounds or the `DisplayServer` fails to capture screenshot.
  func screen_get_image_rect(rect: Rect2i) -> Image: pass

  ## Returns the greatest scale factor of all screens. See also `screen_get_scale`.
  func screen_get_max_scale() -> float: pass

  ## Returns the `screen`'s current orientation. See also `screen_set_orientation`. Returns `SCREEN_LANDSCAPE` if `screen` is invalid.
  func screen_get_orientation(screen: int = -1) -> int: pass

  ## Returns the color of the pixel at the given screen `position`. On multi-monitor setups, the screen position is relative to the virtual desktop area.
  func screen_get_pixel(position: Vector2i) -> Color: pass

  ## Returns the screen's top-left corner position in pixels. Returns `Vector2i.ZERO` if `screen` is invalid. On multi-monitor setups, the screen position is relative to the virtual desktop area. On multi-monitor setups with different screen resolutions or orientations, the origin might be located outside any display like this:
  func screen_get_position(screen: int = -1) -> Vector2i: pass

  ## Returns the current refresh rate of the specified screen. When V-Sync is enabled, this returns the maximum framerate the project can effectively reach. Returns `-1.0` if `screen` is invalid or the `DisplayServer` fails to find the refresh rate for the specified screen.
  func screen_get_refresh_rate(screen: int = -1) -> float: pass

  ## Returns the scale factor of the specified screen by index. Returns `1.0` if `screen` is invalid. See also `screen_get_max_scale`.
  func screen_get_scale(screen: int = -1) -> float: pass

  ## Returns the screen's size in pixels. See also `screen_get_position` and `screen_get_usable_rect`. Returns `Vector2i.ZERO` if `screen` is invalid.
  func screen_get_size(screen: int = -1) -> Vector2i: pass

  ## Returns the portion of the screen that is not obstructed by a status bar in pixels. See also `screen_get_size`.
  func screen_get_usable_rect(screen: int = -1) -> Rect2i: pass

  ## Returns `true` if the screen should never be turned off by the operating system's power-saving measures. See also `screen_set_keep_on`.
  func screen_is_kept_on() -> bool: pass

  ## Sets whether the screen should never be turned off by the operating system's power-saving measures. See also `screen_is_kept_on`.
  func screen_set_keep_on(enable: bool) -> void: pass

  ## Sets the `screen`'s `orientation`. See also `screen_get_orientation`.
  func screen_set_orientation(orientation: int, screen: int = -1) -> void: pass

  ## Displays a toast notification with `title`, `text`, and optionally `image`. `image` should be square, have a maximum edge length of 512 pixels, and should not exceed 4 MB when encoded as PNG. `callback` should accept two arguments: `int` (notification ID) and `NotificationStatus`. Returns the notification ID or `INVALID_NOTIFICATION_ID` if it failed.
  func send_toast_notification(title: String, text: String, image: Texture2D, callback: Callable) -> int: pass

  ## Sets the callback that should be called when a hardware keyboard is connected or disconnected. `callable` should accept a single `bool` argument indicating whether the keyboard has been connected (`true`) or disconnected (`false`).
  func set_hardware_keyboard_connection_change_callback(callable: Callable) -> void: pass

  ## Sets the application icon and icons of all windows with an `Image`. To use icons in the operating system's native format, use `set_native_icon` instead.
  func set_icon(image: Image) -> void: pass

  ## Sets the window icon (usually displayed in the top-left corner) in the operating system's native format. The file at `filename` must be in `.ico` format on Windows or `.icns` on macOS. By using specially crafted `.ico` or `.icns` icons, `set_native_icon` allows specifying different icons depending on the size the icon is displayed at. This size is determined by the operating system and user preferences (including the display scale factor). To use icons in other formats, use `set_icon` instead.
  func set_native_icon(filename: String) -> void: pass

  ## Sets the callback that should be called when the system's theme settings are changed. `callable` should accept zero arguments.
  func set_system_theme_change_callback(callable: Callable) -> void: pass

  ## Opens system emoji and symbol picker.
  func show_emoji_and_symbol_picker() -> void: pass

  ## Returns the rectangle for the given status indicator `id` in screen coordinates. If the status indicator is not visible, returns an empty `Rect2`.
  func status_indicator_get_rect(id: int) -> Rect2: pass

  ## Sets the application status indicator activation callback. `callback` should take two arguments: `int` mouse button index (one of `MouseButton` values) and `Vector2i` click position in screen coordinates.
  func status_indicator_set_callback(id: int, callback: Callable) -> void: pass

  ## Sets the application status indicator icon.
  func status_indicator_set_icon(id: int, icon: Texture2D) -> void: pass

  ## Sets the application status indicator native popup menu.
  func status_indicator_set_menu(id: int, menu_rid: RID) -> void: pass

  ## Sets the application status indicator tooltip.
  func status_indicator_set_tooltip(id: int, tooltip: String) -> void: pass

  ## Returns current active tablet driver name.
  func tablet_get_current_driver() -> String: pass

  ## Returns the total number of available tablet drivers.
  func tablet_get_driver_count() -> int: pass

  ## Returns the tablet driver name for the given index.
  func tablet_get_driver_name(idx: int) -> String: pass

  ## Set active tablet driver name.
  func tablet_set_current_driver(name: String) -> void: pass

  ## Returns an `Array` of voice information dictionaries.
  func tts_get_voices() -> Dictionary[]: pass

  ## Returns a `PackedStringArray` of voice identifiers for the `language`.
  func tts_get_voices_for_language(language: String) -> PackedStringArray: pass

  ## Returns `true` if the synthesizer is in a paused state.
  func tts_is_paused() -> bool: pass

  ## Returns `true` if the synthesizer is generating speech, or have utterance waiting in the queue.
  func tts_is_speaking() -> bool: pass

  ## Puts the synthesizer into a paused state.
  func tts_pause() -> void: pass

  ## Resumes the synthesizer if it was paused.
  func tts_resume() -> void: pass

  ## Adds a callback, which is called when the utterance has started, finished, canceled or reached a text boundary.
  func tts_set_utterance_callback(event: int, callable: Callable) -> void: pass

  ## Adds an utterance to the queue. If `interrupt` is `true`, the queue is cleared first.
  func tts_speak(text: String, voice: String, volume: int = 50, pitch: float = 1.0, rate: float = 1.0, utterance_id: int = 0, interrupt: bool = false) -> void: pass

  ## Stops synthesis in progress and removes all utterances from the queue.
  func tts_stop() -> void: pass

  ## Unregisters an `Object` representing an additional output, that was registered via `register_additional_output`.
  func unregister_additional_output(object: Object) -> void: pass

  ## Returns the on-screen keyboard's height in pixels. Returns `0` if there is no keyboard or if it is currently hidden.
  func virtual_keyboard_get_height() -> int: pass

  ## Hides the virtual keyboard if it is shown, does nothing otherwise.
  func virtual_keyboard_hide() -> void: pass

  ## Shows the virtual keyboard if the platform has one.
  func virtual_keyboard_show(existing_text: String, position: Rect2 = Rect2(0, 0, 0, 0), type: int = 0, max_length: int = -1, cursor_start: int = -1, cursor_end: int = -1) -> void: pass

  ## Sets the mouse cursor position to the given `position` relative to an origin at the upper left corner of the currently focused game Window Manager window.
  func warp_mouse(position: Vector2i) -> void: pass

  ## Returns `true` if anything can be drawn in the window specified by `window_id`, `false` otherwise. Using the `--disable-render-loop` command line argument or a headless build will return `false`.
  func window_can_draw(window_id: int = 0) -> bool: pass

  ## Returns ID of the active popup window, or `INVALID_WINDOW_ID` if there is none.
  func window_get_active_popup() -> int: pass

  ## Returns the `Object.get_instance_id` of the `Window` the `window_id` is attached to.
  func window_get_attached_instance_id(window_id: int = 0) -> int: pass

  ## Returns the screen the window specified by `window_id` is currently positioned on. If the screen overlaps multiple displays, the screen where the window's center is located is returned. See also `window_set_current_screen`. Returns `INVALID_SCREEN` if `window_id` is invalid.
  func window_get_current_screen(window_id: int = 0) -> int: pass

  ## Returns the current value of the given window's `flag`.
  func window_get_flag(flag: int, window_id: int = 0) -> bool: pass

  ## When `window_is_hdr_output_enabled` returns `true`, this returns the current maximum luminance in nits (cd/m²) for HDR output by the window specified by `window_id`. If the maximum luminance is being automatically adjusted based on the screen's capabilities, this method will return that value. Otherwise, it will return the value set by `window_set_hdr_output_max_luminance`. This maximum luminance value is used when calculating `window_get_output_max_linear_value`.
  func window_get_hdr_output_current_max_luminance(window_id: int = 0) -> float: pass

  ## When `window_is_hdr_output_enabled` returns `true`, this returns the current reference white luminance in nits (cd/m²) for HDR output by the window specified by `window_id`. If the reference luminance is being automatically adjusted to match the operating system brightness, this will return that value. Otherwise, it will return the value set by `window_set_hdr_output_reference_luminance`. This reference luminance value is used when calculating `window_get_output_max_linear_value`.
  func window_get_hdr_output_current_reference_luminance(window_id: int = 0) -> float: pass

  ## Returns the maximum luminance in nits (cd/m²) set for HDR output by the window specified by `window_id`. Negative values indicate that the value is being automatically adjusted based on the screen's capabilities. See also `window_get_hdr_output_current_max_luminance`.
  func window_get_hdr_output_max_luminance(window_id: int = 0) -> float: pass

  ## Returns the reference white luminance in nits (cd/m²) set for HDR output by the window specified by `window_id`. Negative values indicate that the value is being automatically adjusted to match the operating system brightness. See also `window_get_hdr_output_current_reference_luminance`.
  func window_get_hdr_output_reference_luminance(window_id: int = 0) -> float: pass

  ## Returns the window's maximum size (in pixels). See also `window_set_max_size`.
  func window_get_max_size(window_id: int = 0) -> Vector2i: pass

  ## Returns the window's minimum size (in pixels). See also `window_set_min_size`.
  func window_get_min_size(window_id: int = 0) -> Vector2i: pass

  ## Returns the mode of the given window.
  func window_get_mode(window_id: int = 0) -> int: pass

  ## Returns internal structure pointers for use in plugins.
  func window_get_native_handle(handle_type: int, window_id: int = 0) -> int: pass

  ## Returns the maximum value for linear color components that can be displayed for the window specified by `window_id`, regardless of SDR or HDR output. Returns `1.0` if HDR is not enabled or not supported. When HDR output is enabled, this is calculated based on `window_get_hdr_output_current_reference_luminance` and `window_get_hdr_output_current_max_luminance`. The `Window.output_max_linear_value_changed` signal will be emitted whenever this value changes. This value is used by tonemapping and other `Environment` effects to ensure that bright colors are presented in the range that can be displayed by this window. Corresponds to `Window.get_output_max_linear_value`.
  func window_get_output_max_linear_value(window_id: int = 0) -> float: pass

  ## Returns the bounding box of control, or menu item that was used to open the popup window, in the screen coordinate system.
  func window_get_popup_safe_rect(window: int) -> Rect2i: pass

  ## Returns the position of the client area of the given window on the screen.
  func window_get_position(window_id: int = 0) -> Vector2i: pass

  ## Returns the position of the given window on the screen including the borders drawn by the operating system. See also `window_get_position`.
  func window_get_position_with_decorations(window_id: int = 0) -> Vector2i: pass

  ## Returns left margins (`x`), right margins (`y`) and height (`z`) of the title that are safe to use (contains no buttons or other elements) when `WINDOW_FLAG_EXTEND_TO_TITLE` flag is set.
  func window_get_safe_title_margins(window_id: int = 0) -> Vector3i: pass

  ## Returns the size of the window specified by `window_id` (in pixels), excluding the borders drawn by the operating system. This is also called the "client area". See also `window_get_size_with_decorations`, `window_set_size` and `window_get_position`.
  func window_get_size(window_id: int = 0) -> Vector2i: pass

  ## Returns the size of the window specified by `window_id` (in pixels), including the borders drawn by the operating system. See also `window_get_size`.
  func window_get_size_with_decorations(window_id: int = 0) -> Vector2i: pass

  ## Returns the estimated window title bar size (including text and window buttons) for the window specified by `window_id` (in pixels). This method does not change the window title.
  func window_get_title_size(title: String, window_id: int = 0) -> Vector2i: pass

  ## Returns the V-Sync mode of the given window.
  func window_get_vsync_mode(window_id: int = 0) -> int: pass

  ## Returns `true` if the window specified by `window_id` is focused.
  func window_is_focused(window_id: int = 0) -> bool: pass

  ## Returns `true` if HDR output is currently enabled for the window specified by `window_id`. The returned value may change dynamically based on system settings, screen capabilities, and which screen the window is currently on.
  func window_is_hdr_output_enabled(window_id: int = 0) -> bool: pass

  ## Returns `true` if HDR output is requested for the window specified by `window_id`. Corresponds to `Window.hdr_output_requested`.
  func window_is_hdr_output_requested(window_id: int = 0) -> bool: pass

  ## Returns `true` if the window specified by `window_id` supports HDR output. This depends on the platform, screen capabilities, system settings, and the screen the window is currently on.
  func window_is_hdr_output_supported(window_id: int = 0) -> bool: pass

  ## Returns `true` if the given window can be maximized (the maximize button is enabled).
  func window_is_maximize_allowed(window_id: int = 0) -> bool: pass

  ## Returns `true` if double-clicking on a window's title should maximize it.
  func window_maximize_on_title_dbl_click() -> bool: pass

  ## Returns `true` if double-clicking on a window's title should minimize it.
  func window_minimize_on_title_dbl_click() -> bool: pass

  ## Moves the window specified by `window_id` to the foreground, so that it is visible over other windows.
  func window_move_to_foreground(window_id: int = 0) -> void: pass

  ## Makes the window specified by `window_id` request attention, which is materialized by the window title and taskbar entry blinking until the window is focused. This usually has no visible effect if the window is currently focused. The exact behavior varies depending on the operating system.
  func window_request_attention(window_id: int = 0) -> void: pass

  ## If `enable` is `true`, HDR output is requested for the window specified by `window_id`. The window will automatically switch between HDR and SDR if it is moved between screens, screen capabilities change, or system settings are modified. This will internally force `Viewport.use_hdr_2d` to be enabled on the main `Viewport`. All other `SubViewport` of the `Window` must have their `Viewport.use_hdr_2d` property enabled to produce HDR output. Corresponds to `Window.hdr_output_requested`.
  func window_request_hdr_output(enable: bool, window_id: int = 0) -> void: pass

  ## Sets the background color of the root window.
  func window_set_color(color: Color) -> void: pass

  ## Moves the window specified by `window_id` to the specified `screen`. See also `window_get_current_screen`.
  func window_set_current_screen(screen: int, window_id: int = 0) -> void: pass

  ## Sets the `callback` that should be called when files are dropped from the operating system's file manager to the window specified by `window_id`. `callback` should take one `PackedStringArray` argument, which is the list of dropped files.
  func window_set_drop_files_callback(callback: Callable, window_id: int = 0) -> void: pass

  ## If set to `true`, this window will always stay on top of its parent window, parent window will ignore input while this window is opened.
  func window_set_exclusive(window_id: int, exclusive: bool) -> void: pass

  ## Enables or disables the given window's given `flag`.
  func window_set_flag(flag: int, enabled: bool, window_id: int = 0) -> void: pass

  ## Sets the maximum luminance in nits (cd/m²) for HDR output by the window specified by `window_id`. If `max_luminance` is negative, the window uses the screen's maximum luminance that is reported by the operating system. By default, this luminance is set to `-1.0` for every window. Typically this property should be left at this default value, but may optionally be exposed through in-game settings to allow the player to correct an inaccurate maximum luminance reported by the operating system. See also `window_get_hdr_output_current_max_luminance` and `window_get_hdr_output_max_luminance`.
  func window_set_hdr_output_max_luminance(max_luminance: float, window_id: int = 0) -> void: pass

  ## Sets the reference white luminance in nits (cd/m²) for HDR output by the window specified by `window_id`. If `reference_luminance` is negative, the window automatically adjusts to the brightness set by the operating system. By default, this luminance is set to `-1.0` for every window. Typically this property should be left at this default value, but may optionally be exposed as an "HDR Brightness" in-game setting to allow the player to adjust the brightness of their game, independently of their device settings. See also `window_get_hdr_output_current_reference_luminance` and `window_get_hdr_output_reference_luminance`.
  func window_set_hdr_output_reference_luminance(reference_luminance: float, window_id: int = 0) -> void: pass

  ## Sets the window icon (usually displayed in the top-left corner) for the window specified by `window_id`.
  func window_set_icon(icon: Image, window_id: int = 0) -> void: pass

  ## Sets whether [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] should be enabled for the window specified by `window_id`. See also `window_set_ime_position`.
  func window_set_ime_active(active: bool, window_id: int = 0) -> void: pass

  ## Sets the position of the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] popup for the specified `window_id`. Only effective if `window_set_ime_active` was set to `true` for the specified `window_id`.
  func window_set_ime_position(position: Vector2i, window_id: int = 0) -> void: pass

  ## Sets a rectangle which should not be obstructed by the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] popup for the specified `window_id`. Only effective if `window_set_ime_active` was set to `true` for the specified `window_id`.
  func window_set_ime_rect(rect: Rect2i, window_id: int = 0) -> void: pass

  ## Sets the `callback` that should be called when any `InputEvent` is sent to the window specified by `window_id`.
  func window_set_input_event_callback(callback: Callable, window_id: int = 0) -> void: pass

  ## Sets the `callback` that should be called when text is entered using the virtual keyboard to the window specified by `window_id`.
  func window_set_input_text_callback(callback: Callable, window_id: int = 0) -> void: pass

  ## Sets the maximum size of the window specified by `window_id` in pixels. Normally, the user will not be able to drag the window to make it larger than the specified size. See also `window_get_max_size`.
  func window_set_max_size(max_size: Vector2i, window_id: int = 0) -> void: pass

  ## Sets the minimum size for the given window to `min_size` in pixels. Normally, the user will not be able to drag the window to make it smaller than the specified size. See also `window_get_min_size`.
  func window_set_min_size(min_size: Vector2i, window_id: int = 0) -> void: pass

  ## Sets window mode for the given window to `mode`.
  func window_set_mode(mode: int, window_id: int = 0) -> void: pass

  ## Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be passed through.
  func window_set_mouse_passthrough(region: PackedVector2Array, window_id: int = 0) -> void: pass

  ## Sets the bounding box of control, or menu item that was used to open the popup window, in the screen coordinate system. Clicking this area will not auto-close this popup.
  func window_set_popup_safe_rect(window: int, rect: Rect2i) -> void: pass

  ## Sets the position of the given window to `position`. On multi-monitor setups, the screen position is relative to the virtual desktop area. On multi-monitor setups with different screen resolutions or orientations, the origin may be located outside any display like this:
  func window_set_position(position: Vector2i, window_id: int = 0) -> void: pass

  ## Sets the `callback` that will be called when the window specified by `window_id` is moved or resized.
  func window_set_rect_changed_callback(callback: Callable, window_id: int = 0) -> void: pass

  ## Sets the size of the given window to `size` (in pixels). See also `window_get_size` and `window_get_position`.
  func window_set_size(size: Vector2i, window_id: int = 0) -> void: pass

  ## Sets the type and state of the progress bar on the taskbar/dock icon of the window specified by `window_id`. See `ProgressState` for possible values and how each mode behaves.
  func window_set_taskbar_progress_state(state: int, window_id: int = 0) -> void: pass

  ## Creates a progress bar on the taskbar/dock icon of the window specified by `window_id` if it does not exist, sets the progress of the icon.
  func window_set_taskbar_progress_value(value: float, window_id: int = 0) -> void: pass

  ## Sets the title of the given window to `title`.
  func window_set_title(title: String, window_id: int = 0) -> void: pass

  ## Sets window transient parent. Transient window will be destroyed with its transient parent and will return focus to their parent when closed. The transient window is displayed on top of a non-exclusive full-screen parent window. Transient windows can't enter full-screen mode.
  func window_set_transient(window_id: int, parent_window_id: int) -> void: pass

  ## Sets the V-Sync mode of the given window. See also [member ProjectSettings.display/window/vsync/vsync_mode].
  func window_set_vsync_mode(vsync_mode: int, window_id: int = 0) -> void: pass

  ## When `WINDOW_FLAG_EXTEND_TO_TITLE` flag is set, set offset to the center of the first titlebar button.
  func window_set_window_buttons_offset(offset: Vector2i, window_id: int = 0) -> void: pass

  ## Sets the `callback` that will be called when an event occurs in the window specified by `window_id`.
  func window_set_window_event_callback(callback: Callable, window_id: int = 0) -> void: pass

  ## Starts an interactive drag operation on the window with the given `window_id`, using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's title bar. Using this method allows the window to participate in space switching, tiling, and other system features.
  func window_start_drag(window_id: int = 0) -> void: pass

  ## Starts an interactive resize operation on the window with the given `window_id`, using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's edge.
  func window_start_resize(edge: int, window_id: int = 0) -> void: pass

  ## Emitted when the screen orientation changes. `orientation` is the new orientation.
  signal orientation_changed(orientation: int)

  ## Display server supports global menu. This allows the application to display its menu items in the operating system's top bar. macOS
  const FEATURE_GLOBAL_MENU = 0

  ## Display server supports multiple windows that can be moved outside of the main window. Windows, macOS, Linux (X11)
  const FEATURE_SUBWINDOWS = 1

  ## Display server supports touchscreen input. Windows, Linux (X11/Wayland), Android, iOS, Web
  const FEATURE_TOUCHSCREEN = 2

  ## Display server supports mouse input. Windows, macOS, Linux (X11/Wayland), Android, Web
  const FEATURE_MOUSE = 3

  ## Display server supports warping mouse coordinates to keep the mouse cursor constrained within an area, but looping when one of the edges is reached. Windows, macOS, Linux (X11/Wayland)
  const FEATURE_MOUSE_WARP = 4

  ## Display server supports setting and getting clipboard data. See also `FEATURE_CLIPBOARD_PRIMARY`. Windows, macOS, Linux (X11/Wayland), Android, iOS, Web
  const FEATURE_CLIPBOARD = 5

  ## Display server supports popping up a virtual keyboard when requested to input text without a physical keyboard. Android, iOS, Web
  const FEATURE_VIRTUAL_KEYBOARD = 6

  ## Display server supports setting the mouse cursor shape to be different from the default. Windows, macOS, Linux (X11/Wayland), Android, Web
  const FEATURE_CURSOR_SHAPE = 7

  ## Display server supports setting the mouse cursor shape to a custom image. Windows, macOS, Linux (X11/Wayland), Web
  const FEATURE_CUSTOM_CURSOR_SHAPE = 8

  ## Display server supports spawning text dialogs using the operating system's native look-and-feel. See `dialog_show`. Windows, macOS
  const FEATURE_NATIVE_DIALOG = 9

  ## Display server supports [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url], which is commonly used for inputting Chinese/Japanese/Korean text. This is handled by the operating system, rather than by Godot. Windows, macOS, Linux (X11)
  const FEATURE_IME = 10

  ## Display server supports windows can use per-pixel transparency to make windows behind them partially or fully visible. Windows, macOS, Linux (X11/Wayland), Android
  const FEATURE_WINDOW_TRANSPARENCY = 11

  ## Display server supports querying the operating system's display scale factor. This allows automatically detecting the hiDPI display reliably, instead of guessing based on the screen resolution and the display's reported DPI (which might be unreliable due to broken monitor EDID). Windows, Linux (Wayland), macOS
  const FEATURE_HIDPI = 12

  ## Display server supports changing the window icon (usually displayed in the top-left corner). Windows, macOS, Linux (X11/Wayland)
  const FEATURE_ICON = 13

  ## Display server supports changing the window icon (usually displayed in the top-left corner). Windows, macOS
  const FEATURE_NATIVE_ICON = 14

  ## Display server supports changing the screen orientation. Android, iOS
  const FEATURE_ORIENTATION = 15

  ## Display server supports V-Sync status can be changed from the default (which is forced to be enabled platforms not supporting this feature). Windows, macOS, Linux (X11/Wayland)
  const FEATURE_SWAP_BUFFERS = 16

  ## Display server supports Primary clipboard can be used. This is a different clipboard from `FEATURE_CLIPBOARD`. Linux (X11/Wayland)
  const FEATURE_CLIPBOARD_PRIMARY = 18

  ## Display server supports text-to-speech. See `tts_*` methods. Windows, macOS, Linux (X11/Wayland), Android, iOS, Web
  const FEATURE_TEXT_TO_SPEECH = 19

  ## Display server supports expanding window content to the title. See `WINDOW_FLAG_EXTEND_TO_TITLE`. macOS
  const FEATURE_EXTEND_TO_TITLE = 20

  ## Display server supports reading screen pixels. See `screen_get_pixel`.
  const FEATURE_SCREEN_CAPTURE = 21

  ## Display server supports application status indicators.
  const FEATURE_STATUS_INDICATOR = 22

  ## Display server supports native help system search callbacks. See `help_set_search_callbacks`.
  const FEATURE_NATIVE_HELP = 23

  ## Display server supports spawning text input dialogs using the operating system's native look-and-feel. See `dialog_input_text`. Windows, macOS
  const FEATURE_NATIVE_DIALOG_INPUT = 24

  ## Display server supports spawning dialogs for selecting files or directories using the operating system's native look-and-feel. See `file_dialog_show`. Windows, macOS, Linux (X11/Wayland), Android
  const FEATURE_NATIVE_DIALOG_FILE = 25

  ## The display server supports all features of `FEATURE_NATIVE_DIALOG_FILE`, with the added functionality of Options and native dialog file access to `res://` and `user://` paths. See `file_dialog_show` and `file_dialog_with_options_show`. Windows, macOS, Linux (X11/Wayland)
  const FEATURE_NATIVE_DIALOG_FILE_EXTRA = 26

  ## The display server supports initiating window drag and resize operations on demand. See `window_start_drag` and `window_start_resize`.
  const FEATURE_WINDOW_DRAG = 27

  ## Display server supports `WINDOW_FLAG_EXCLUDE_FROM_CAPTURE` window flag. Windows, macOS
  const FEATURE_SCREEN_EXCLUDE_FROM_CAPTURE = 28

  ## Display server supports embedding a window from another process. Windows, Linux (X11), macOS
  const FEATURE_WINDOW_EMBEDDING = 29

  ## Native file selection dialog supports MIME types as filters.
  const FEATURE_NATIVE_DIALOG_FILE_MIME = 30

  ## Display server supports system emoji and symbol picker. Windows, macOS
  const FEATURE_EMOJI_AND_SYMBOL_PICKER = 31

  ## Display server supports native color picker. Linux (X11/Wayland)
  const FEATURE_NATIVE_COLOR_PICKER = 32

  ## Display server automatically fits popups according to the screen boundaries. Window nodes should not attempt to do that themselves.
  const FEATURE_SELF_FITTING_WINDOWS = 33

  ## Display server supports interaction with screen reader or Braille display. Linux (X11/Wayland), macOS, Windows
  const FEATURE_ACCESSIBILITY_SCREEN_READER = 34

  ## Display server supports HDR output. Linux (Wayland), macOS, iOS, visionOS, Windows
  const FEATURE_HDR_OUTPUT = 35

  ## Display server supports putting the application in picture-in-picture mode. Android
  const FEATURE_PIP_MODE = 36

  ## Display server is embedding windows to another process. macOS
  const FEATURE_EMBEDDED = 37

  ## Unknown or custom role.
  const ROLE_UNKNOWN = 0

  ## Default dialog button element.
  const ROLE_DEFAULT_BUTTON = 1

  ## Audio player element.
  const ROLE_AUDIO = 2

  ## Video player element.
  const ROLE_VIDEO = 3

  ## Non-editable text label.
  const ROLE_STATIC_TEXT = 4

  ## Container element. Elements with this role are used for internal structure and ignored by screen readers.
  const ROLE_CONTAINER = 5

  ## Panel container element.
  const ROLE_PANEL = 6

  ## Button element.
  const ROLE_BUTTON = 7

  ## Link element.
  const ROLE_LINK = 8

  ## Check box element.
  const ROLE_CHECK_BOX = 9

  ## Radio button element.
  const ROLE_RADIO_BUTTON = 10

  ## Check button element.
  const ROLE_CHECK_BUTTON = 11

  ## Scroll bar element.
  const ROLE_SCROLL_BAR = 12

  ## Scroll container element.
  const ROLE_SCROLL_VIEW = 13

  ## Container splitter handle element.
  const ROLE_SPLITTER = 14

  ## Slider element.
  const ROLE_SLIDER = 15

  ## Spin box element.
  const ROLE_SPIN_BUTTON = 16

  ## Progress indicator element.
  const ROLE_PROGRESS_INDICATOR = 17

  ## Editable text field element.
  const ROLE_TEXT_FIELD = 18

  ## Multiline editable text field element.
  const ROLE_MULTILINE_TEXT_FIELD = 19

  ## Color picker element.
  const ROLE_COLOR_PICKER = 20

  ## Table element.
  const ROLE_TABLE = 21

  ## Table/tree cell element.
  const ROLE_CELL = 22

  ## Table/tree row element.
  const ROLE_ROW = 23

  ## Table/tree row group element.
  const ROLE_ROW_GROUP = 24

  ## Table/tree row header element.
  const ROLE_ROW_HEADER = 25

  ## Table/tree column header element.
  const ROLE_COLUMN_HEADER = 26

  ## Tree view element.
  const ROLE_TREE = 27

  ## Tree view item element.
  const ROLE_TREE_ITEM = 28

  ## List element.
  const ROLE_LIST = 29

  ## List item element.
  const ROLE_LIST_ITEM = 30

  ## List view element.
  const ROLE_LIST_BOX = 31

  ## List view item element.
  const ROLE_LIST_BOX_OPTION = 32

  ## Tab bar element.
  const ROLE_TAB_BAR = 33

  ## Tab bar item element.
  const ROLE_TAB = 34

  ## Tab panel element.
  const ROLE_TAB_PANEL = 35

  ## Menu bar element.
  const ROLE_MENU_BAR = 36

  ## Popup menu element.
  const ROLE_MENU = 37

  ## Popup menu item element.
  const ROLE_MENU_ITEM = 38

  ## Popup menu check button item element.
  const ROLE_MENU_ITEM_CHECK_BOX = 39

  ## Popup menu radio button item element.
  const ROLE_MENU_ITEM_RADIO = 40

  ## Image element.
  const ROLE_IMAGE = 41

  ## Window element.
  const ROLE_WINDOW = 42

  ## Embedded window title bar element.
  const ROLE_TITLE_BAR = 43

  ## Dialog window element.
  const ROLE_DIALOG = 44

  ## Tooltip element.
  const ROLE_TOOLTIP = 45

  ## Region/landmark element. Screen readers can navigate between regions using landmark navigation.
  const ROLE_REGION = 46

  ## Unifor text run.
  const ROLE_TEXT_RUN = 47

  ## Popup menu.
  const POPUP_MENU = 0

  ## Popup list.
  const POPUP_LIST = 1

  ## Popup tree view.
  const POPUP_TREE = 2

  ## Popup dialog.
  const POPUP_DIALOG = 3

  ## Element is hidden for accessibility tools.
  const FLAG_HIDDEN = 0

  ## Element supports multiple item selection.
  const FLAG_MULTISELECTABLE = 1

  ## Element require user input.
  const FLAG_REQUIRED = 2

  ## Element is a visited link.
  const FLAG_VISITED = 3

  ## Element content is not ready (e.g. loading).
  const FLAG_BUSY = 4

  ## Element is modal window.
  const FLAG_MODAL = 5

  ## Element allows touches to be passed through when a screen reader is in touch exploration mode.
  const FLAG_TOUCH_PASSTHROUGH = 6

  ## Element is text field with selectable but read-only text.
  const FLAG_READONLY = 7

  ## Element is disabled.
  const FLAG_DISABLED = 8

  ## Element clips children.
  const FLAG_CLIPS_CHILDREN = 9

  ## Single click action, callback argument is not set.
  const ACTION_CLICK = 0

  ## Focus action, callback argument is not set.
  const ACTION_FOCUS = 1

  ## Blur action, callback argument is not set.
  const ACTION_BLUR = 2

  ## Collapse action, callback argument is not set.
  const ACTION_COLLAPSE = 3

  ## Expand action, callback argument is not set.
  const ACTION_EXPAND = 4

  ## Decrement action, callback argument is not set.
  const ACTION_DECREMENT = 5

  ## Increment action, callback argument is not set.
  const ACTION_INCREMENT = 6

  ## Hide tooltip action, callback argument is not set.
  const ACTION_HIDE_TOOLTIP = 7

  ## Show tooltip action, callback argument is not set.
  const ACTION_SHOW_TOOLTIP = 8

  ## Set text selection action, callback argument is set to `Dictionary` with the following keys:
  const ACTION_SET_TEXT_SELECTION = 9

  ## Replace text action, callback argument is set to `String` with the replacement text.
  const ACTION_REPLACE_SELECTED_TEXT = 10

  ## Scroll backward action, callback argument is not set.
  const ACTION_SCROLL_BACKWARD = 11

  ## Scroll down action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_DOWN = 12

  ## Scroll forward action, callback argument is not set.
  const ACTION_SCROLL_FORWARD = 13

  ## Scroll left action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_LEFT = 14

  ## Scroll right action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_RIGHT = 15

  ## Scroll up action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_UP = 16

  ## Scroll into view action, callback argument is set to `AccessibilityScrollHint`.
  const ACTION_SCROLL_INTO_VIEW = 17

  ## Scroll to point action, callback argument is set to `Vector2` with the relative point coordinates.
  const ACTION_SCROLL_TO_POINT = 18

  ## Set scroll offset action, callback argument is set to `Vector2` with the scroll offset.
  const ACTION_SET_SCROLL_OFFSET = 19

  ## Set value action, callback argument is set to `String` or number with the new value.
  const ACTION_SET_VALUE = 20

  ## Show context menu action, callback argument is not set.
  const ACTION_SHOW_CONTEXT_MENU = 21

  ## Custom action, callback argument is set to the integer action ID.
  const ACTION_CUSTOM = 22

  ## Indicates that updates to the live region should not be presented.
  const LIVE_OFF = 0

  ## Indicates that updates to the live region should be presented at the next opportunity (for example at the end of speaking the current sentence).
  const LIVE_POLITE = 1

  ## Indicates that updates to the live region have the highest priority and should be presented immediately.
  const LIVE_ASSERTIVE = 2

  ## The amount by which to scroll. A single item of a list, line of text.
  const SCROLL_UNIT_ITEM = 0

  ## The amount by which to scroll. A single page.
  const SCROLL_UNIT_PAGE = 1

  ## A preferred position for the node scrolled into view. Top-left edge of the scroll container.
  const SCROLL_HINT_TOP_LEFT = 0

  ## A preferred position for the node scrolled into view. Bottom-right edge of the scroll container.
  const SCROLL_HINT_BOTTOM_RIGHT = 1

  ## A preferred position for the node scrolled into view. Top edge of the scroll container.
  const SCROLL_HINT_TOP_EDGE = 2

  ## A preferred position for the node scrolled into view. Bottom edge of the scroll container.
  const SCROLL_HINT_BOTTOM_EDGE = 3

  ## A preferred position for the node scrolled into view. Left edge of the scroll container.
  const SCROLL_HINT_LEFT_EDGE = 4

  ## A preferred position for the node scrolled into view. Right edge of the scroll container.
  const SCROLL_HINT_RIGHT_EDGE = 5

  ## Makes the mouse cursor visible if it is hidden.
  const MOUSE_MODE_VISIBLE = 0

  ## Makes the mouse cursor hidden if it is visible.
  const MOUSE_MODE_HIDDEN = 1

  ## Captures the mouse. The mouse will be hidden and its position locked at the center of the window manager's window.
  const MOUSE_MODE_CAPTURED = 2

  ## Confines the mouse cursor to the game window, and make it visible.
  const MOUSE_MODE_CONFINED = 3

  ## Confines the mouse cursor to the game window, and make it hidden.
  const MOUSE_MODE_CONFINED_HIDDEN = 4

  ## Max value of the `MouseMode`.
  const MOUSE_MODE_MAX = 5

  ## The ID that refers to a screen that does not exist. This is returned by some `DisplayServer` methods if no screen matches the requested result.
  const INVALID_SCREEN = -1

  ## Represents the screen containing the mouse pointer.
  const SCREEN_WITH_MOUSE_FOCUS = -4

  ## Represents the screen containing the window with the keyboard focus.
  const SCREEN_WITH_KEYBOARD_FOCUS = -3

  ## Represents the primary screen.
  const SCREEN_PRIMARY = -2

  ## Represents the screen where the main window is located. This is usually the default value in functions that allow specifying one of several screens.
  const SCREEN_OF_MAIN_WINDOW = -1

  ## The ID of the main window spawned by the engine, which can be passed to methods expecting a `window_id`.
  const MAIN_WINDOW_ID = 0

  ## The ID that refers to a nonexistent window. This is returned by some `DisplayServer` methods if no window matches the requested result.
  const INVALID_WINDOW_ID = -1

  ## The ID that refers to a nonexistent application status indicator.
  const INVALID_INDICATOR_ID = -1

  ## The ID that refers to a nonexistent toast notification.
  const INVALID_NOTIFICATION_ID = -1

  ## Default landscape orientation.
  const SCREEN_LANDSCAPE = 0

  ## Default portrait orientation.
  const SCREEN_PORTRAIT = 1

  ## Reverse landscape orientation (upside down).
  const SCREEN_REVERSE_LANDSCAPE = 2

  ## Reverse portrait orientation (upside down).
  const SCREEN_REVERSE_PORTRAIT = 3

  ## Automatic landscape orientation (default or reverse depending on sensor).
  const SCREEN_SENSOR_LANDSCAPE = 4

  ## Automatic portrait orientation (default or reverse depending on sensor).
  const SCREEN_SENSOR_PORTRAIT = 5

  ## Automatic landscape or portrait orientation (default or reverse depending on sensor).
  const SCREEN_SENSOR = 6

  ## The hinge is closed.
  const SCREEN_HINGE_STATUS_CLOSED = 0

  ## The hinge is fully open.
  const SCREEN_HINGE_STATUS_FULLY_OPEN = 1

  ## The hinge is partially open.
  const SCREEN_HINGE_STATUS_PARTIALLY_OPEN = 2

  ## The status of the hinge is unknown, or device has no hinge.
  const SCREEN_HINGE_STATUS_UNKNOWN = 3

  ## Unspecified screen sensor orientation.
  const SENSOR_ORIENTATION_UNDEFINED = 0

  ## Portrait orientation (either standard portrait or reverse portrait).
  const SENSOR_ORIENTATION_PORTRAIT = 1

  ## Landscape orientation (either standard landscape or reverse landscape).
  const SENSOR_ORIENTATION_LANDSCAPE = 2

  ## Default text virtual keyboard.
  const KEYBOARD_TYPE_DEFAULT = 0

  ## Multiline virtual keyboard.
  const KEYBOARD_TYPE_MULTILINE = 1

  ## Virtual number keypad, useful for PIN entry.
  const KEYBOARD_TYPE_NUMBER = 2

  ## Virtual number keypad, useful for entering fractional numbers.
  const KEYBOARD_TYPE_NUMBER_DECIMAL = 3

  ## Virtual phone number keypad.
  const KEYBOARD_TYPE_PHONE = 4

  ## Virtual keyboard with additional keys to assist with typing email addresses.
  const KEYBOARD_TYPE_EMAIL_ADDRESS = 5

  ## Virtual keyboard for entering a password. On most platforms, this should disable autocomplete and autocapitalization.
  const KEYBOARD_TYPE_PASSWORD = 6

  ## Virtual keyboard with additional keys to assist with typing URLs.
  const KEYBOARD_TYPE_URL = 7

  ## Arrow cursor shape. This is the default when not pointing anything that overrides the mouse cursor, such as a `LineEdit` or `TextEdit`.
  const CURSOR_ARROW = 0

  ## I-beam cursor shape. This is used by default when hovering a control that accepts text input, such as `LineEdit` or `TextEdit`.
  const CURSOR_IBEAM = 1

  ## Pointing hand cursor shape. This is used by default when hovering a `LinkButton` or a URL tag in a `RichTextLabel`.
  const CURSOR_POINTING_HAND = 2

  ## Crosshair cursor. This is intended to be displayed when the user needs precise aim over an element, such as a rectangle selection tool or a color picker.
  const CURSOR_CROSS = 3

  ## Wait cursor. On most cursor themes, this displays a spinning icon besides the arrow. Intended to be used for non-blocking operations (when the user can do something else at the moment). See also `CURSOR_BUSY`.
  const CURSOR_WAIT = 4

  ## Wait cursor. On most cursor themes, this replaces the arrow with a spinning icon. Intended to be used for blocking operations (when the user can't do anything else at the moment). See also `CURSOR_WAIT`.
  const CURSOR_BUSY = 5

  ## Dragging hand cursor. This is displayed during drag-and-drop operations. See also `CURSOR_CAN_DROP`.
  const CURSOR_DRAG = 6

  ## "Can drop" cursor. This is displayed during drag-and-drop operations if hovering over a `Control` that can accept the drag-and-drop event. On most cursor themes, this displays a dragging hand with an arrow symbol besides it. See also `CURSOR_DRAG`.
  const CURSOR_CAN_DROP = 7

  ## Forbidden cursor. This is displayed during drag-and-drop operations if the hovered `Control` can't accept the drag-and-drop event.
  const CURSOR_FORBIDDEN = 8

  ## Vertical resize cursor. Intended to be displayed when the hovered `Control` can be vertically resized using the mouse. See also `CURSOR_VSPLIT`.
  const CURSOR_VSIZE = 9

  ## Horizontal resize cursor. Intended to be displayed when the hovered `Control` can be horizontally resized using the mouse. See also `CURSOR_HSPLIT`.
  const CURSOR_HSIZE = 10

  ## Secondary diagonal resize cursor (top-right/bottom-left). Intended to be displayed when the hovered `Control` can be resized on both axes at once using the mouse.
  const CURSOR_BDIAGSIZE = 11

  ## Main diagonal resize cursor (top-left/bottom-right). Intended to be displayed when the hovered `Control` can be resized on both axes at once using the mouse.
  const CURSOR_FDIAGSIZE = 12

  ## Move cursor. Intended to be displayed when the hovered `Control` can be moved using the mouse.
  const CURSOR_MOVE = 13

  ## Vertical split cursor. This is displayed when hovering a `Control` with splits that can be vertically resized using the mouse, such as `VSplitContainer`. On some cursor themes, this cursor may have the same appearance as `CURSOR_VSIZE`.
  const CURSOR_VSPLIT = 14

  ## Horizontal split cursor. This is displayed when hovering a `Control` with splits that can be horizontally resized using the mouse, such as `HSplitContainer`. On some cursor themes, this cursor may have the same appearance as `CURSOR_HSIZE`.
  const CURSOR_HSPLIT = 15

  ## Help cursor. On most cursor themes, this displays a question mark icon instead of the mouse cursor. Intended to be used when the user has requested help on the next element that will be clicked.
  const CURSOR_HELP = 16

  ## Represents the size of the `CursorShape` enum.
  const CURSOR_MAX = 17

  ## The native file dialog allows selecting one, and only one file.
  const FILE_DIALOG_MODE_OPEN_FILE = 0

  ## The native file dialog allows selecting multiple files.
  const FILE_DIALOG_MODE_OPEN_FILES = 1

  ## The native file dialog only allows selecting a directory, disallowing the selection of any file.
  const FILE_DIALOG_MODE_OPEN_DIR = 2

  ## The native file dialog allows selecting one file or directory.
  const FILE_DIALOG_MODE_OPEN_ANY = 3

  ## The native file dialog will warn when a file exists.
  const FILE_DIALOG_MODE_SAVE_FILE = 4

  ## Windowed mode, i.e. `Window` doesn't occupy the whole screen (unless set to the size of the screen).
  const WINDOW_MODE_WINDOWED = 0

  ## Minimized window mode, i.e. `Window` is not visible and available on window manager's window list. Normally happens when the minimize button is pressed.
  const WINDOW_MODE_MINIMIZED = 1

  ## Maximized window mode, i.e. `Window` will occupy whole screen area except task bar and still display its borders. Normally happens when the maximize button is pressed.
  const WINDOW_MODE_MAXIMIZED = 2

  ## Full screen mode with full multi-window support.
  const WINDOW_MODE_FULLSCREEN = 3

  ## A single window full screen mode. This mode has less overhead, but only one window can be open on a given screen at a time (opening a child window or application switching will trigger a full screen transition).
  const WINDOW_MODE_EXCLUSIVE_FULLSCREEN = 4

  ## Stops displaying progress and returns the button to its normal state.
  const PROGRESS_STATE_NOPROGRESS = 0

  ## The progress indicator shows an indeterminate progress.
  const PROGRESS_STATE_INDETERMINATE = 1

  ## The progress indicator shows progress normally.
  const PROGRESS_STATE_NORMAL = 2

  ## The progress indicator shows that an error has occurred.
  const PROGRESS_STATE_ERROR = 3

  ## The progress indicator shows it was paused.
  const PROGRESS_STATE_PAUSED = 4

  ## The window can't be resized by dragging its resize grip. It's still possible to resize the window using `window_set_size`. This flag is ignored for full screen windows.
  const WINDOW_FLAG_RESIZE_DISABLED = 0

  ## The window do not have native title bar and other decorations. This flag is ignored for full-screen windows.
  const WINDOW_FLAG_BORDERLESS = 1

  ## The window is floating on top of all other windows. This flag is ignored for full-screen windows.
  const WINDOW_FLAG_ALWAYS_ON_TOP = 2

  ## The window background can be transparent.
  const WINDOW_FLAG_TRANSPARENT = 3

  ## The window can't be focused. No-focus window will ignore all input, except mouse clicks.
  const WINDOW_FLAG_NO_FOCUS = 4

  ## Window is part of menu or `OptionButton` dropdown. This flag can't be changed when the window is visible. An active popup window will exclusively receive all input, without stealing focus from its parent. Popup windows are automatically closed when uses click outside it, or when an application is switched. Popup window must have transient parent set (see `window_set_transient`).
  const WINDOW_FLAG_POPUP = 5

  ## Window content is expanded to the full size of the window. Unlike borderless window, the frame is left intact and can be used to resize the window, title bar is transparent, but have minimize/maximize/close buttons.
  const WINDOW_FLAG_EXTEND_TO_TITLE = 6

  ## All mouse events are passed to the underlying window of the same application.
  const WINDOW_FLAG_MOUSE_PASSTHROUGH = 7

  ## Window style is overridden, forcing sharp corners.
  const WINDOW_FLAG_SHARP_CORNERS = 8

  ## Window is excluded from screenshots taken by `screen_get_image`, `screen_get_image_rect`, and `screen_get_pixel`.
  const WINDOW_FLAG_EXCLUDE_FROM_CAPTURE = 9

  ## Signals the window manager that this window is supposed to be an implementation-defined "popup" (usually a floating, borderless, untileable and immovable child window).
  const WINDOW_FLAG_POPUP_WM_HINT = 10

  ## Window minimize button is disabled.
  const WINDOW_FLAG_MINIMIZE_DISABLED = 11

  ## Window maximize button is disabled.
  const WINDOW_FLAG_MAXIMIZE_DISABLED = 12

  ## Represents the size of the `WindowFlags` enum.
  const WINDOW_FLAG_MAX = 13

  ## Sent when the mouse pointer enters the window.
  const WINDOW_EVENT_MOUSE_ENTER = 0

  ## Sent when the mouse pointer exits the window.
  const WINDOW_EVENT_MOUSE_EXIT = 1

  ## Sent when the window grabs focus.
  const WINDOW_EVENT_FOCUS_IN = 2

  ## Sent when the window loses focus.
  const WINDOW_EVENT_FOCUS_OUT = 3

  ## Sent when the user has attempted to close the window (e.g. close button is pressed).
  const WINDOW_EVENT_CLOSE_REQUEST = 4

  ## Sent when the device "Back" button is pressed.
  const WINDOW_EVENT_GO_BACK_REQUEST = 5

  ## Sent when the window is moved to the display with different DPI, or display DPI is changed.
  const WINDOW_EVENT_DPI_CHANGE = 6

  ## Sent when the window title bar decoration is changed (e.g. `WINDOW_FLAG_EXTEND_TO_TITLE` is set or window entered/exited full screen mode).
  const WINDOW_EVENT_TITLEBAR_CHANGE = 7

  ## Sent when the window has been forcibly closed by the display server. The window will immediately hide and clean any internal rendering references.
  const WINDOW_EVENT_FORCE_CLOSE = 8

  ## Sent when the output max linear value returned by `Window.get_output_max_linear_value` has changed.
  const WINDOW_EVENT_OUTPUT_MAX_LINEAR_VALUE_CHANGED = 9

  ## Sent when the status or angle of the hinge has changed.
  const WINDOW_EVENT_HINGE_STATUS_CHANGED = 10

  ## Top-left edge of a window.
  const WINDOW_EDGE_TOP_LEFT = 0

  ## Top edge of a window.
  const WINDOW_EDGE_TOP = 1

  ## Top-right edge of a window.
  const WINDOW_EDGE_TOP_RIGHT = 2

  ## Left edge of a window.
  const WINDOW_EDGE_LEFT = 3

  ## Right edge of a window.
  const WINDOW_EDGE_RIGHT = 4

  ## Bottom-left edge of a window.
  const WINDOW_EDGE_BOTTOM_LEFT = 5

  ## Bottom edge of a window.
  const WINDOW_EDGE_BOTTOM = 6

  ## Bottom-right edge of a window.
  const WINDOW_EDGE_BOTTOM_RIGHT = 7

  ## Represents the size of the `WindowResizeEdge` enum.
  const WINDOW_EDGE_MAX = 8

  ## User activates a toast notification through a click or touch.
  const NOTIFICATION_ACTIVATED = 0

  ## A toast notification expires or is explicitly dismissed by the user.
  const NOTIFICATION_DISMISSED = 1

  ## Attempts to raise a toast notification failed.
  const NOTIFICATION_FAILED = 2

  ## No vertical synchronization, which means the engine will display frames as fast as possible (tearing may be visible). Framerate is unlimited (regardless of `Engine.max_fps`).
  const VSYNC_DISABLED = 0

  ## Default vertical synchronization mode, the image is displayed only on vertical blanking intervals (no tearing is visible). Framerate is limited by the monitor refresh rate (regardless of `Engine.max_fps`).
  const VSYNC_ENABLED = 1

  ## Behaves like `VSYNC_DISABLED` when the framerate drops below the screen's refresh rate to reduce stuttering (tearing may be visible). Otherwise, vertical synchronization is enabled to avoid tearing. Framerate is limited by the monitor refresh rate (regardless of `Engine.max_fps`). Behaves like `VSYNC_ENABLED` when using the Compatibility rendering method.
  const VSYNC_ADAPTIVE = 2

  ## Displays the most recent image in the queue on vertical blanking intervals, while rendering to the other images (no tearing is visible). Framerate is unlimited (regardless of `Engine.max_fps`).
  const VSYNC_MAILBOX = 3

  ## Display handle:
  const DISPLAY_HANDLE = 0

  ## Window handle:
  const WINDOW_HANDLE = 1

  ## Window view:
  const WINDOW_VIEW = 2

  ## OpenGL context (only with the Compatibility renderer):
  const OPENGL_CONTEXT = 3

  ## - Windows: `EGLDisplay` for the window (ANGLE).
  const EGL_DISPLAY = 4

  ## - Windows: `EGLConfig` for the window (ANGLE).
  const EGL_CONFIG = 5

  ## The GLX `VisualID` for the window.
  const GLX_VISUALID = 6

  ## The `GLXFBConfig` for the window.
  const GLX_FBCONFIG = 7

  ## Utterance has begun to be spoken.
  const TTS_UTTERANCE_STARTED = 0

  ## Utterance was successfully finished.
  const TTS_UTTERANCE_ENDED = 1

  ## Utterance was canceled, or TTS service was unable to process it.
  const TTS_UTTERANCE_CANCELED = 2

  ## Utterance reached a word or sentence boundary.
  const TTS_UTTERANCE_BOUNDARY = 3
