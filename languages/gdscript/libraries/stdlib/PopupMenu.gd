## A modal window used to display a list of options.
class PopupMenu extends Popup:

  ## Checks the provided `event` against the `PopupMenu`'s shortcuts and accelerators, and activates the first item with matching events. If `for_global_only` is `true`, only shortcuts and accelerators with `global` set to `true` will be called.
  func activate_item_by_event(event: InputEvent, for_global_only: bool = false) -> bool: pass

  ## Adds a new checkable item with text `label`.
  func add_check_item(label: String, id: int = -1, accel: int = 0) -> void: pass

  ## Adds a new checkable item and assigns the specified `Shortcut` to it. Sets the label of the checkbox to the `Shortcut`'s name.
  func add_check_shortcut(shortcut: Shortcut, id: int = -1, global: bool = false) -> void: pass

  ## Adds a new checkable item with text `label` and icon `texture`.
  func add_icon_check_item(texture: Texture2D, label: String, id: int = -1, accel: int = 0) -> void: pass

  ## Adds a new checkable item and assigns the specified `Shortcut` and icon `texture` to it. Sets the label of the checkbox to the `Shortcut`'s name.
  func add_icon_check_shortcut(texture: Texture2D, shortcut: Shortcut, id: int = -1, global: bool = false) -> void: pass

  ## Adds a new item with text `label` and icon `texture`.
  func add_icon_item(texture: Texture2D, label: String, id: int = -1, accel: int = 0) -> void: pass

  ## Same as `add_icon_check_item`, but uses a radio check button.
  func add_icon_radio_check_item(texture: Texture2D, label: String, id: int = -1, accel: int = 0) -> void: pass

  ## Same as `add_icon_check_shortcut`, but uses a radio check button.
  func add_icon_radio_check_shortcut(texture: Texture2D, shortcut: Shortcut, id: int = -1, global: bool = false) -> void: pass

  ## Adds a new item and assigns the specified `Shortcut` and icon `texture` to it. Sets the label of the checkbox to the `Shortcut`'s name.
  func add_icon_shortcut(texture: Texture2D, shortcut: Shortcut, id: int = -1, global: bool = false, allow_echo: bool = false) -> void: pass

  ## Adds a new item with text `label`.
  func add_item(label: String, id: int = -1, accel: int = 0) -> void: pass

  ## Adds a new multistate item with text `label`.
  func add_multistate_item(label: String, max_states: int, default_state: int = 0, id: int = -1, accel: int = 0) -> void: pass

  ## Adds a new radio check button with text `label`.
  func add_radio_check_item(label: String, id: int = -1, accel: int = 0) -> void: pass

  ## Adds a new radio check button and assigns a `Shortcut` to it. Sets the label of the checkbox to the `Shortcut`'s name.
  func add_radio_check_shortcut(shortcut: Shortcut, id: int = -1, global: bool = false) -> void: pass

  ## Adds a separator between items. Separators also occupy an index, which you can set by using the `id` parameter.
  func add_separator(label: String = "", id: int = -1) -> void: pass

  ## Adds a `Shortcut`.
  func add_shortcut(shortcut: Shortcut, id: int = -1, global: bool = false, allow_echo: bool = false) -> void: pass

  ## Adds an item that will act as a submenu of the parent `PopupMenu` node when clicked. The `submenu` argument must be the name of an existing `PopupMenu` that has been added as a child to this node. This submenu will be shown when the item is clicked, hovered for long enough, or activated using the `ui_select` or `ui_right` input actions.
  func add_submenu_item(label: String, submenu: String, id: int = -1) -> void: pass

  ## Adds an item that will act as a submenu of the parent `PopupMenu` node when clicked. This submenu will be shown when the item is clicked, hovered for long enough, or activated using the `ui_select` or `ui_right` input actions.
  func add_submenu_node_item(label: String, submenu: PopupMenu, id: int = -1) -> void: pass

  ## Removes all items from the `PopupMenu`. If `free_submenus` is `true`, the submenu nodes are automatically freed.
  func clear(free_submenus: bool = false) -> void: pass

  ## Returns the index of the currently focused item. Returns `-1` if no item is focused.
  func get_focused_item() -> int: pass

  ## Returns the accelerator of the item at the given `index`. An accelerator is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The return value is an integer which is generally a combination of `KeyModifierMask`s and `Key`s using bitwise OR such as `KEY_MASK_CTRL | KEY_A` (`kbd`Ctrl + A[/kbd]). If no accelerator is defined for the specified `index`, `get_item_accelerator` returns `0` (corresponding to [constant @GlobalScope.KEY_NONE]).
  func get_item_accelerator(index: int) -> int: pass

  ## Returns the auto translate mode of the item at the given `index`.
  func get_item_auto_translate_mode(index: int) -> int: pass

  ## Returns the icon of the item at the given `index`.
  func get_item_icon(index: int) -> Texture2D: pass

  ## Returns the maximum allowed width of the icon for the item at the given `index`.
  func get_item_icon_max_width(index: int) -> int: pass

  ## Returns a `Color` modulating the item's icon at the given `index`.
  func get_item_icon_modulate(index: int) -> Color: pass

  ## Returns the ID of the item at the given `index`.
  func get_item_id(index: int) -> int: pass

  ## Returns the horizontal offset of the item at the given `index`.
  func get_item_indent(index: int) -> int: pass

  ## Returns the index of the item containing the specified `id`. The index is automatically assigned to each item by the engine when added and represents the order items will be displayed.
  func get_item_index(id: int) -> int: pass

  ## Returns item's text language code.
  func get_item_language(index: int) -> String: pass

  ## Returns the metadata of the specified item, which might be of any type. You can set it with `set_item_metadata`, which provides a simple way of assigning context data to items.
  func get_item_metadata(index: int) -> Variant: pass

  ## Returns the state of the item at the given `index`.
  func get_item_multistate(index: int) -> int: pass

  ## Returns the max states of the item at the given `index`.
  func get_item_multistate_max(index: int) -> int: pass

  ## Returns the `Shortcut` associated with the item at the given `index`.
  func get_item_shortcut(index: int) -> Shortcut: pass

  ## Returns the submenu name of the item at the given `index`. See `add_submenu_item` for more info on how to add a submenu.
  func get_item_submenu(index: int) -> String: pass

  ## Returns the submenu of the item at the given `index`, or `null` if no submenu was added. See `add_submenu_node_item` for more info on how to add a submenu.
  func get_item_submenu_node(index: int) -> PopupMenu: pass

  ## Returns the text of the item at the given `index`.
  func get_item_text(index: int) -> String: pass

  ## Returns item's text base writing direction.
  func get_item_text_direction(index: int) -> int: pass

  ## Returns the tooltip associated with the item at the given `index`.
  func get_item_tooltip(index: int) -> String: pass

  ## Returns `true` if the item at the given `index` is checkable in some way, i.e. if it has a checkbox or radio button.
  func is_item_checkable(index: int) -> bool: pass

  ## Returns `true` if the item at the given `index` is checked.
  func is_item_checked(index: int) -> bool: pass

  ## Returns `true` if the item at the given `index` is disabled. When it is disabled it can't be selected, or its action invoked.
  func is_item_disabled(index: int) -> bool: pass

  ## Returns `true` if the item at the given `index` is in an indeterminate state. This only applies to checkable items and is represented visually by a horizontal line instead of a checkmark or radio button.
  func is_item_indeterminate(index: int) -> bool: pass

  ## Returns `true` if the item at the given `index` has radio button-style checkability.
  func is_item_radio_checkable(index: int) -> bool: pass

  ## Returns `true` if the item is a separator. If it is, it will be displayed as a line. See `add_separator` for more info on how to add a separator.
  func is_item_separator(index: int) -> bool: pass

  ## Returns `true` if the specified item's shortcut is disabled.
  func is_item_shortcut_disabled(index: int) -> bool: pass

  ## Returns `true` if the system native menu is supported and currently used by this `PopupMenu`.
  func is_native_menu() -> bool: pass

  ## Returns `true` if the menu is bound to the special system menu.
  func is_system_menu() -> bool: pass

  ## Removes the item at the given `index` from the menu.
  func remove_item(index: int) -> void: pass

  ## Moves the scroll view to make the item at the given `index` visible.
  func scroll_to_item(index: int) -> void: pass

  ## Sets the currently focused item as the given `index`.
  func set_focused_item(index: int) -> void: pass

  ## Sets the accelerator of the item at the given `index`. An accelerator is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. `accel` is generally a combination of `KeyModifierMask`s and `Key`s using bitwise OR such as `KEY_MASK_CTRL | KEY_A` (`kbd`Ctrl + A[/kbd]).
  func set_item_accelerator(index: int, accel: int) -> void: pass

  ## Sets whether the item at the given `index` has a checkbox. If `false`, sets the type of the item to plain text.
  func set_item_as_checkable(index: int, enable: bool) -> void: pass

  ## Sets the type of the item at the given `index` to radio button. If `false`, sets the type of the item to plain text.
  func set_item_as_radio_checkable(index: int, enable: bool) -> void: pass

  ## Mark the item at the given `index` as a separator, which means that it would be displayed as a line. If `false`, sets the type of the item to plain text.
  func set_item_as_separator(index: int, enable: bool) -> void: pass

  ## Sets the auto translate mode of the item at the given `index`.
  func set_item_auto_translate_mode(index: int, mode: int) -> void: pass

  ## Sets the checkstate status of the item at the given `index`.
  func set_item_checked(index: int, checked: bool) -> void: pass

  ## Enables/disables the item at the given `index`. When it is disabled, it can't be selected and its action can't be invoked.
  func set_item_disabled(index: int, disabled: bool) -> void: pass

  ## Replaces the `Texture2D` icon of the item at the given `index`.
  func set_item_icon(index: int, icon: Texture2D) -> void: pass

  ## Sets the maximum allowed width of the icon for the item at the given `index`. This limit is applied on top of the default size of the icon and on top of [theme_item icon_max_width]. The height is adjusted according to the icon's ratio.
  func set_item_icon_max_width(index: int, width: int) -> void: pass

  ## Sets a modulating `Color` of the item's icon at the given `index`.
  func set_item_icon_modulate(index: int, modulate: Color) -> void: pass

  ## Sets the `id` of the item at the given `index`.
  func set_item_id(index: int, id: int) -> void: pass

  ## Sets the horizontal offset of the item at the given `index`.
  func set_item_indent(index: int, indent: int) -> void: pass

  ## Sets the indeterminate status of the item at the given `index`. This only applies to checkable items and is represented visually by a horizontal line instead of a checkmark or radio button.
  func set_item_indeterminate(index: int, indeterminate: bool) -> void: pass

  ## Changes the index of the item at index `index` to be at index `target_index`. This can be used to move an item above other items. The moved item will keep the same ID, even if it was generated from the original index.
  func set_item_index(index: int, target_index: int) -> void: pass

  ## Sets the language code of the text for the item at the given index to `language`. This is used for line-breaking and text shaping algorithms. If `language` is empty, the current locale is used.
  func set_item_language(index: int, language: String) -> void: pass

  ## Sets the metadata of an item, which may be of any type. You can later get it with `get_item_metadata`, which provides a simple way of assigning context data to items.
  func set_item_metadata(index: int, metadata: Variant) -> void: pass

  ## Sets the state of a multistate item. See `add_multistate_item` for details.
  func set_item_multistate(index: int, state: int) -> void: pass

  ## Sets the max states of a multistate item. See `add_multistate_item` for details.
  func set_item_multistate_max(index: int, max_states: int) -> void: pass

  ## Sets a `Shortcut` for the item at the given `index`.
  func set_item_shortcut(index: int, shortcut: Shortcut, global: bool = false) -> void: pass

  ## Disables the `Shortcut` of the item at the given `index`.
  func set_item_shortcut_disabled(index: int, disabled: bool) -> void: pass

  ## Sets the submenu of the item at the given `index`. The submenu is the name of a child `PopupMenu` node that would be shown when the item is clicked.
  func set_item_submenu(index: int, submenu: String) -> void: pass

  ## Sets the submenu of the item at the given `index`. The submenu is a `PopupMenu` node that would be shown when the item is clicked. It must either be a child of this `PopupMenu` or has no parent (in which case it will be automatically added as a child). If the `submenu` popup has another parent, this method will fail.
  func set_item_submenu_node(index: int, submenu: PopupMenu) -> void: pass

  ## Sets the text of the item at the given `index`.
  func set_item_text(index: int, text: String) -> void: pass

  ## Sets item's text base writing direction.
  func set_item_text_direction(index: int, direction: int) -> void: pass

  ## Sets the `String` tooltip of the item at the given `index`.
  func set_item_tooltip(index: int, tooltip: String) -> void: pass

  ## Toggles the check state of the item at the given `index`.
  func toggle_item_checked(index: int) -> void: pass

  ## Cycle to the next state of a multistate item. See `add_multistate_item` for details.
  func toggle_item_multistate(index: int) -> void: pass

  ## Emitted when the user navigated to an item of some `id` using the [member ProjectSettings.input/ui_up] or [member ProjectSettings.input/ui_down] input action.
  signal id_focused(id: int)

  ## Emitted when an item of some `id` is pressed. Also emitted when its accelerator is activated on macOS.
  signal id_pressed(id: int)

  ## Emitted when an item of some `index` is pressed. Also emitted when its accelerator is activated on macOS.
  signal index_pressed(index: int)

  ## Emitted when any item is added, modified or removed.
  signal menu_changed()

  ## If `true`, allows navigating `PopupMenu` with letter keys.
  var allow_search: bool

  ## Overrides `Viewport.canvas_item_default_texture_filter` on `PopupMenu`. Defaults to `4`.
  var canvas_item_default_texture_filter: int

  ## Overrides `Viewport.canvas_item_default_texture_repeat` on `PopupMenu`. Defaults to `3`.
  var canvas_item_default_texture_repeat: int

  ## If `true`, hides the `PopupMenu` when a checkbox or radio button is selected.
  var hide_on_checkable_item_selection: bool

  ## If `true`, hides the `PopupMenu` when an item is selected.
  var hide_on_item_selection: bool

  ## If `true`, hides the `PopupMenu` when a state item is selected.
  var hide_on_state_item_selection: bool

  ## The number of items currently in the list.
  var item_count: int

  ## The checkable item type of the item at `index`.
  var item_{index}/checkable: int

  ## If `true`, the item at `index` is checked.
  var item_{index}/checked: bool

  ## If `true`, the item at `index` is disabled.
  var item_{index}/disabled: bool

  ## The icon of the item at `index`.
  var item_{index}/icon: Texture2D

  ## The ID of the item at `index`.
  var item_{index}/id: int

  ## If `true`, the item at `index` is in an indeterminate state.
  var item_{index}/indeterminate: bool

  ## If `true`, the item at `index` is a separator.
  var item_{index}/separator: bool

  ## The text of the item at `index`.
  var item_{index}/text: String

  ## If `true`, `MenuBar` will use native menu when supported.
  var prefer_native_menu: bool

  ## If `true`, shows a search bar at the top of the `PopupMenu` for filtering items. See `search_bar_min_item_count` for dynamically controlling its visibility based on the number of items.
  var search_bar_enabled: bool

  ## If `true`, enables fuzzy searching in the `PopupMenu` search bar. This allows the search results to include items that almost match the search query, as well items that match the individual characters of the search query, but not in sequence.
  var search_bar_fuzzy_search_enabled: bool

  ## Sets the maximum number of mismatches allowed in each search result when fuzzy searching is enabled for the `PopupMenu` search bar. Any item with more mismatches will be hidden from the search results.
  var search_bar_fuzzy_search_max_misses: int

  ## If `true`, enables highlighting of all of the substrings that together match the search query.
  var search_bar_highlights_enabled: bool

  ## Sets the minimum number of items required for the search bar to be visible. `search_bar_enabled` must be `true` for this to have any effect. Separator items are not counted.
  var search_bar_min_item_count: int

  ## If `true`, shrinks `PopupMenu` to minimum height when it's shown.
  var shrink_height: bool

  ## If `true`, shrinks `PopupMenu` to minimum width when it's shown.
  var shrink_width: bool

  ## Sets the delay time in seconds for the submenu item to popup on mouse hovering. If the popup menu is added as a child of another (acting as a submenu), it will inherit the delay time of the parent menu item.
  var submenu_popup_delay: float

  ## If set to one of the values of `NativeMenu.SystemMenus`, this `PopupMenu` is bound to the special system menu. Only one `PopupMenu` can be bound to each special menu at a time.
  var system_menu_id: int

  ## Overrides `Window.transparent` on `PopupMenu`. Defaults to `true`.
  var transparent: bool

  ## Overrides `Viewport.transparent_bg` on `PopupMenu`. Defaults to `true`.
  var transparent_bg: bool
