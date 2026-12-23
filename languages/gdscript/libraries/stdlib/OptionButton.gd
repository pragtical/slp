## A button that brings up a dropdown with selectable options when pressed.
class OptionButton extends Button:

  ## Adds an item, with a `texture` icon, text `label` and (optionally) `id`. If no `id` is passed, the item index will be used as the item's ID. New items are appended at the end.
  func add_icon_item(texture: Texture2D, label: String, id: int = -1) -> void: pass

  ## Adds an item, with text `label` and (optionally) `id`. If no `id` is passed, the item index will be used as the item's ID. New items are appended at the end.
  func add_item(label: String, id: int = -1) -> void: pass

  ## Adds a separator to the list of items. Separators help to group items, and can optionally be given a `text` header. A separator also gets an index assigned, and is appended at the end of the item list.
  func add_separator(text: String = "") -> void: pass

  ## Clears all the items in the `OptionButton`.
  func clear() -> void: pass

  ## Returns the auto translate mode of the item at index `idx`.
  func get_item_auto_translate_mode(idx: int) -> int: pass

  ## Returns the icon of the item at index `idx`.
  func get_item_icon(idx: int) -> Texture2D: pass

  ## Returns the ID of the item at index `idx`.
  func get_item_id(idx: int) -> int: pass

  ## Returns the index of the item with the given `id`.
  func get_item_index(id: int) -> int: pass

  ## Retrieves the metadata of an item. Metadata may be any type and can be used to store extra information about an item, such as an external string ID.
  func get_item_metadata(idx: int) -> Variant: pass

  ## Returns the text of the item at index `idx`.
  func get_item_text(idx: int) -> String: pass

  ## Returns the tooltip of the item at index `idx`.
  func get_item_tooltip(idx: int) -> String: pass

  ## Returns the `PopupMenu` contained in this button.
  func get_popup() -> PopupMenu: pass

  ## Returns the index of the first item which is not disabled, or marked as a separator. If `from_last` is `true`, the items will be searched in reverse order.
  func get_selectable_item(from_last: bool = false) -> int: pass

  ## Returns the ID of the selected item, or `-1` if no item is selected.
  func get_selected_id() -> int: pass

  ## Gets the metadata of the selected item. Metadata for items can be set using `set_item_metadata`.
  func get_selected_metadata() -> Variant: pass

  ## Returns `true` if this button contains at least one item which is not disabled, or marked as a separator.
  func has_selectable_items() -> bool: pass

  ## Returns `true` if the item at index `idx` is disabled.
  func is_item_disabled(idx: int) -> bool: pass

  ## Returns `true` if the item at index `idx` is marked as a separator.
  func is_item_separator(idx: int) -> bool: pass

  ## Removes the item at index `idx`.
  func remove_item(idx: int) -> void: pass

  ## Selects an item by index and makes it the current item. This will work even if the item is disabled.
  func select(idx: int) -> void: pass

  ## If `true`, shortcuts are disabled and cannot be used to trigger the button.
  func set_disable_shortcuts(disabled: bool) -> void: pass

  ## Sets the auto translate mode of the item at index `idx`.
  func set_item_auto_translate_mode(idx: int, mode: int) -> void: pass

  ## Sets whether the item at index `idx` is disabled.
  func set_item_disabled(idx: int, disabled: bool) -> void: pass

  ## Sets the icon of the item at index `idx`.
  func set_item_icon(idx: int, texture: Texture2D) -> void: pass

  ## Sets the ID of the item at index `idx`.
  func set_item_id(idx: int, id: int) -> void: pass

  ## Sets the metadata of an item. Metadata may be of any type and can be used to store extra information about an item, such as an external string ID.
  func set_item_metadata(idx: int, metadata: Variant) -> void: pass

  ## Sets the text of the item at index `idx`.
  func set_item_text(idx: int, text: String) -> void: pass

  ## Sets the tooltip of the item at index `idx`.
  func set_item_tooltip(idx: int, tooltip: String) -> void: pass

  ## Adjusts popup position and sizing for the `OptionButton`, then shows the `PopupMenu`. Prefer this over using `get_popup().popup()`.
  func show_popup() -> void: pass

  ## Emitted when the user navigates to an item using the [member ProjectSettings.input/ui_up] or [member ProjectSettings.input/ui_down] input actions. The index of the item focused is passed as argument.
  signal item_focused(index: int)

  ## Emitted when the current item has been changed by the user. The index of the item selected is passed as argument.
  signal item_selected(index: int)

  ## Overrides `BaseButton.action_mode` on `OptionButton`. Defaults to `0`.
  var action_mode: int

  ## Overrides `Button.alignment` on `OptionButton`. Defaults to `0`.
  var alignment: int

  ## If `true`, the currently selected item can be selected again.
  var allow_reselect: bool

  ## If `true`, minimum size will be determined by the longest item's width, instead of the currently selected one's. It will also take the popup's margins into account, making the button match its total width.
  var fit_to_longest_item: bool

  ## The number of items to select from.
  var item_count: int

  ## If `true`, the item at `index` is disabled.
  var popup/item_{index}/disabled: bool

  ## The icon of the item at `index`.
  var popup/item_{index}/icon: Texture2D

  ## The ID of the item at `index`.
  var popup/item_{index}/id: int

  ## If `true`, the item at `index` is a separator.
  var popup/item_{index}/separator: bool

  ## The text of the item at `index`.
  var popup/item_{index}/text: String

  ## If `true`, shows a search bar at the top of the `PopupMenu` for filtering items. See `search_bar_min_item_count` for dynamically controlling its visibility based on the number of items.
  var search_bar_enabled: bool

  ## If `true`, enables fuzzy searching in the `PopupMenu` search bar. This allows the search results to include items that almost match the search query, as well items that match the individual characters of the search query, but not in sequence.
  var search_bar_fuzzy_search_enabled: bool

  ## Sets the maximum number of mismatches allowed in each search result when fuzzy searching is enabled for the `PopupMenu` search bar. Any item with more mismatches will be hidden from the search results.
  var search_bar_fuzzy_search_max_misses: int

  ## Sets the minimum number of items required for the `PopupMenu` search bar to be visible. `search_bar_enabled` must be `true` for this to have any effect.
  var search_bar_min_item_count: int

  ## The index of the currently selected item, or `-1` if no item is selected.
  var selected: int

  ## Overrides `BaseButton.toggle_mode` on `OptionButton`. Defaults to `true`.
  var toggle_mode: bool
