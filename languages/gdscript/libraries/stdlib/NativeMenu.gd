## A server interface for OS native menus.
class NativeMenu extends Object:

  ## Adds a new checkable item with text `label` to the global menu `rid`.
  func add_check_item(rid: RID, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new checkable item with text `label` and icon `icon` to the global menu `rid`.
  func add_icon_check_item(rid: RID, icon: Texture2D, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new item with text `label` and icon `icon` to the global menu `rid`.
  func add_icon_item(rid: RID, icon: Texture2D, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new radio-checkable item with text `label` and icon `icon` to the global menu `rid`.
  func add_icon_radio_check_item(rid: RID, icon: Texture2D, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new item with text `label` to the global menu `rid`.
  func add_item(rid: RID, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new item with text `label` to the global menu `rid`.
  func add_multistate_item(rid: RID, label: String, max_states: int, default_state: int, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a new radio-checkable item with text `label` to the global menu `rid`.
  func add_radio_check_item(rid: RID, label: String, callback: Callable = Callable(), key_callback: Callable = Callable(), tag: Variant = null, accelerator: int = 0, index: int = -1) -> int: pass

  ## Adds a separator between items to the global menu `rid`. Separators also occupy an index.
  func add_separator(rid: RID, index: int = -1) -> int: pass

  ## Adds an item that will act as a submenu of the global menu `rid`. The `submenu_rid` argument is the RID of the global menu that will be shown when the item is clicked.
  func add_submenu_item(rid: RID, label: String, submenu_rid: RID, tag: Variant = null, index: int = -1) -> int: pass

  ## Removes all items from the global menu `rid`.
  func clear(rid: RID) -> void: pass

  ## Creates a new global menu object.
  func create_menu() -> RID: pass

  ## Returns the index of the item with the submenu specified by `submenu_rid`. Indices are automatically assigned to each item by the engine.
  func find_item_index_with_submenu(rid: RID, submenu_rid: RID) -> int: pass

  ## Returns the index of the item with the specified `tag`. Indices are automatically assigned to each item by the engine.
  func find_item_index_with_tag(rid: RID, tag: Variant) -> int: pass

  ## Returns the index of the item with the specified `text`. Indices are automatically assigned to each item by the engine.
  func find_item_index_with_text(rid: RID, text: String) -> int: pass

  ## Frees a global menu object created by this `NativeMenu`.
  func free_menu(rid: RID) -> void: pass

  ## Returns the accelerator of the item at index `idx`. Accelerators are special combinations of keys that activate the item, no matter which control is focused.
  func get_item_accelerator(rid: RID, idx: int) -> int: pass

  ## Returns the callback of the item at index `idx`.
  func get_item_callback(rid: RID, idx: int) -> Callable: pass

  ## Returns number of items in the global menu `rid`.
  func get_item_count(rid: RID) -> int: pass

  ## Returns the icon of the item at index `idx`.
  func get_item_icon(rid: RID, idx: int) -> Texture2D: pass

  ## Returns the horizontal offset of the item at the given `idx`.
  func get_item_indentation_level(rid: RID, idx: int) -> int: pass

  ## Returns the callback of the item accelerator at index `idx`.
  func get_item_key_callback(rid: RID, idx: int) -> Callable: pass

  ## Returns number of states of a multistate item. See `add_multistate_item` for details.
  func get_item_max_states(rid: RID, idx: int) -> int: pass

  ## Returns the state of a multistate item. See `add_multistate_item` for details.
  func get_item_state(rid: RID, idx: int) -> int: pass

  ## Returns the submenu ID of the item at index `idx`. See `add_submenu_item` for more info on how to add a submenu.
  func get_item_submenu(rid: RID, idx: int) -> RID: pass

  ## Returns the metadata of the specified item, which might be of any type. You can set it with `set_item_tag`, which provides a simple way of assigning context data to items.
  func get_item_tag(rid: RID, idx: int) -> Variant: pass

  ## Returns the text of the item at index `idx`.
  func get_item_text(rid: RID, idx: int) -> String: pass

  ## Returns the tooltip associated with the specified index `idx`.
  func get_item_tooltip(rid: RID, idx: int) -> String: pass

  ## Returns global menu minimum width.
  func get_minimum_width(rid: RID) -> float: pass

  ## Returns global menu close callback.
  func get_popup_close_callback(rid: RID) -> Callable: pass

  ## Returns global menu open callback.
  func get_popup_open_callback(rid: RID) -> Callable: pass

  ## Returns global menu size.
  func get_size(rid: RID) -> Vector2: pass

  ## Returns RID of a special system menu.
  func get_system_menu(menu_id: int) -> RID: pass

  ## Returns readable name of a special system menu.
  func get_system_menu_name(menu_id: int) -> String: pass

  ## Returns the text of the system menu item.
  func get_system_menu_text(menu_id: int) -> String: pass

  ## Returns `true` if the specified `feature` is supported by the current `NativeMenu`, `false` otherwise.
  func has_feature(feature: int) -> bool: pass

  ## Returns `true` if `rid` is valid global menu.
  func has_menu(rid: RID) -> bool: pass

  ## Returns `true` if a special system menu is supported.
  func has_system_menu(menu_id: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is checkable in some way, i.e. if it has a checkbox or radio button.
  func is_item_checkable(rid: RID, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is checked.
  func is_item_checked(rid: RID, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is disabled. When it is disabled it can't be selected, or its action invoked.
  func is_item_disabled(rid: RID, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is hidden.
  func is_item_hidden(rid: RID, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is indeterminate.
  func is_item_indeterminate(rid: RID, idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` has radio button-style checkability.
  func is_item_radio_checkable(rid: RID, idx: int) -> bool: pass

  ## Returns `true` if the menu is currently opened.
  func is_opened(rid: RID) -> bool: pass

  ## Return `true` is global menu is a special system menu.
  func is_system_menu(rid: RID) -> bool: pass

  ## Shows the global menu at `position` in the screen coordinates.
  func popup(rid: RID, position: Vector2i) -> void: pass

  ## Removes the item at index `idx` from the global menu `rid`.
  func remove_item(rid: RID, idx: int) -> void: pass

  ## Sets the menu text layout direction from right-to-left if `is_rtl` is `true`.
  func set_interface_direction(rid: RID, is_rtl: bool) -> void: pass

  ## Sets the accelerator of the item at index `idx`. `keycode` can be a single `Key`, or a combination of `KeyModifierMask`s and `Key`s using bitwise OR such as `KEY_MASK_CTRL | KEY_A` (`kbd`Ctrl + A[/kbd]).
  func set_item_accelerator(rid: RID, idx: int, keycode: int) -> void: pass

  ## Sets the callback of the item at index `idx`. Callback is emitted when an item is pressed.
  func set_item_callback(rid: RID, idx: int, callback: Callable) -> void: pass

  ## Sets whether the item at index `idx` has a checkbox. If `false`, sets the type of the item to plain text.
  func set_item_checkable(rid: RID, idx: int, checkable: bool) -> void: pass

  ## Sets the checkstate status of the item at index `idx`.
  func set_item_checked(rid: RID, idx: int, checked: bool) -> void: pass

  ## Enables/disables the item at index `idx`. When it is disabled, it can't be selected and its action can't be invoked.
  func set_item_disabled(rid: RID, idx: int, disabled: bool) -> void: pass

  ## Hides/shows the item at index `idx`. When it is hidden, an item does not appear in a menu and its action cannot be invoked.
  func set_item_hidden(rid: RID, idx: int, hidden: bool) -> void: pass

  ## Sets the callback of the item at index `idx`. The callback is emitted when an item is hovered.
  func set_item_hover_callbacks(rid: RID, idx: int, callback: Callable) -> void: pass

  ## Replaces the `Texture2D` icon of the specified `idx`.
  func set_item_icon(rid: RID, idx: int, icon: Texture2D) -> void: pass

  ## Sets the horizontal offset of the item at the given `idx`.
  func set_item_indentation_level(rid: RID, idx: int, level: int) -> void: pass

  ## Sets the indeterminate status of the item at index `idx`.
  func set_item_indeterminate(rid: RID, idx: int, indeterminate: bool) -> void: pass

  ## Changes the index of the item at index `idx` to be at index `target_idx`. This can be used to move an item above other items.
  func set_item_index(rid: RID, idx: int, target_idx: int) -> int: pass

  ## Sets the callback of the item at index `idx`. Callback is emitted when its accelerator is activated.
  func set_item_key_callback(rid: RID, idx: int, key_callback: Callable) -> void: pass

  ## Sets number of state of a multistate item. See `add_multistate_item` for details.
  func set_item_max_states(rid: RID, idx: int, max_states: int) -> void: pass

  ## Sets the type of the item at the specified index `idx` to radio button. If `false`, sets the type of the item to plain text.
  func set_item_radio_checkable(rid: RID, idx: int, checkable: bool) -> void: pass

  ## Sets the state of a multistate item. See `add_multistate_item` for details.
  func set_item_state(rid: RID, idx: int, state: int) -> void: pass

  ## Sets the submenu RID of the item at index `idx`. The submenu is a global menu that would be shown when the item is clicked.
  func set_item_submenu(rid: RID, idx: int, submenu_rid: RID) -> void: pass

  ## Sets the metadata of an item, which may be of any type. You can later get it with `get_item_tag`, which provides a simple way of assigning context data to items.
  func set_item_tag(rid: RID, idx: int, tag: Variant) -> void: pass

  ## Sets the text of the item at index `idx`.
  func set_item_text(rid: RID, idx: int, text: String) -> void: pass

  ## Sets the `String` tooltip of the item at the specified index `idx`.
  func set_item_tooltip(rid: RID, idx: int, tooltip: String) -> void: pass

  ## Sets the minimum width of the global menu.
  func set_minimum_width(rid: RID, width: float) -> void: pass

  ## Registers callable to emit when the menu is about to show.
  func set_popup_close_callback(rid: RID, callback: Callable) -> void: pass

  ## Registers callable to emit after the menu is closed.
  func set_popup_open_callback(rid: RID, callback: Callable) -> void: pass

  ## Sets the text of the system menu item.
  func set_system_menu_text(menu_id: int, name: String) -> void: pass

  ## `NativeMenu` supports native global main menu.
  const FEATURE_GLOBAL_MENU = 0

  ## `NativeMenu` supports native popup menus.
  const FEATURE_POPUP_MENU = 1

  ## `NativeMenu` supports menu open and close callbacks.
  const FEATURE_OPEN_CLOSE_CALLBACK = 2

  ## `NativeMenu` supports menu item hover callback.
  const FEATURE_HOVER_CALLBACK = 3

  ## `NativeMenu` supports menu item accelerator/key callback.
  const FEATURE_KEY_CALLBACK = 4

  ## Invalid special system menu ID.
  const INVALID_MENU_ID = 0

  ## Global main menu ID.
  const MAIN_MENU_ID = 1

  ## Application (first menu after "Apple" menu on macOS) menu ID.
  const APPLICATION_MENU_ID = 2

  ## "Window" menu ID (on macOS this menu includes standard window control items and a list of open windows).
  const WINDOW_MENU_ID = 3

  ## "Help" menu ID (on macOS this menu includes help search bar).
  const HELP_MENU_ID = 4

  ## Dock icon right-click menu ID (on macOS this menu include standard application control items and a list of open windows).
  const DOCK_MENU_ID = 5
