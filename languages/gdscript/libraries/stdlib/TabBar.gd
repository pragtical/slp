## A control that provides a horizontal bar with tabs.
class TabBar extends Control:

  ## Adds a new tab.
  func add_tab(title: String = "", icon: Texture2D = null) -> void: pass

  ## Clears all tabs.
  func clear_tabs() -> void: pass

  ## Moves the scroll view to make the tab visible.
  func ensure_tab_visible(idx: int) -> void: pass

  ## Returns `true` if the offset buttons (the ones that appear when there's not enough space for all tabs) are visible.
  func get_offset_buttons_visible() -> bool: pass

  ## Returns the previously active tab index.
  func get_previous_tab() -> int: pass

  ## Returns the icon for the right button of the tab at index `tab_idx` or `null` if the right button has no icon.
  func get_tab_button_icon(tab_idx: int) -> Texture2D: pass

  ## Returns the icon for the tab at index `tab_idx` or `null` if the tab has no icon.
  func get_tab_icon(tab_idx: int) -> Texture2D: pass

  ## Returns the maximum allowed width of the icon for the tab at index `tab_idx`.
  func get_tab_icon_max_width(tab_idx: int) -> int: pass

  ## Returns the index of the tab at local coordinates `point`. Returns `-1` if the point is outside the control boundaries or if there's no tab at the queried position.
  func get_tab_idx_at_point(point: Vector2) -> int: pass

  ## Returns tab title language code.
  func get_tab_language(tab_idx: int) -> String: pass

  ## Returns the metadata value set to the tab at index `tab_idx` using `set_tab_metadata`. If no metadata was previously set, returns `null` by default.
  func get_tab_metadata(tab_idx: int) -> Variant: pass

  ## Returns the number of hidden tabs offsetted to the left.
  func get_tab_offset() -> int: pass

  ## Returns tab `Rect2` with local position and size.
  func get_tab_rect(tab_idx: int) -> Rect2: pass

  ## Returns tab title text base writing direction.
  func get_tab_text_direction(tab_idx: int) -> int: pass

  ## Returns the title of the tab at index `tab_idx`.
  func get_tab_title(tab_idx: int) -> String: pass

  ## Returns the tooltip text of the tab at index `tab_idx`.
  func get_tab_tooltip(tab_idx: int) -> String: pass

  ## Returns `true` if the tab at index `tab_idx` is disabled.
  func is_tab_disabled(tab_idx: int) -> bool: pass

  ## Returns `true` if the tab at index `tab_idx` is hidden.
  func is_tab_hidden(tab_idx: int) -> bool: pass

  ## Moves a tab from `from` to `to`.
  func move_tab(from: int, to: int) -> void: pass

  ## Removes the tab at index `tab_idx`.
  func remove_tab(tab_idx: int) -> void: pass

  ## Selects the first available tab with greater index than the currently selected. Returns `true` if tab selection changed.
  func select_next_available() -> bool: pass

  ## Selects the first available tab with lower index than the currently selected. Returns `true` if tab selection changed.
  func select_previous_available() -> bool: pass

  ## Sets an `icon` for the button of the tab at index `tab_idx` (located to the right, before the close button), making it visible and clickable (See `tab_button_pressed`). Giving it a `null` value will hide the button.
  func set_tab_button_icon(tab_idx: int, icon: Texture2D) -> void: pass

  ## If `disabled` is `true`, disables the tab at index `tab_idx`, making it non-interactable.
  func set_tab_disabled(tab_idx: int, disabled: bool) -> void: pass

  ## If `hidden` is `true`, hides the tab at index `tab_idx`, making it disappear from the tab area.
  func set_tab_hidden(tab_idx: int, hidden: bool) -> void: pass

  ## Sets an `icon` for the tab at index `tab_idx`.
  func set_tab_icon(tab_idx: int, icon: Texture2D) -> void: pass

  ## Sets the maximum allowed width of the icon for the tab at index `tab_idx`. This limit is applied on top of the default size of the icon and on top of [theme_item icon_max_width]. The height is adjusted according to the icon's ratio.
  func set_tab_icon_max_width(tab_idx: int, width: int) -> void: pass

  ## Sets the language code of the title for the tab at index `tab_idx` to `language`. This is used for line-breaking and text shaping algorithms. If `language` is empty, the current locale is used.
  func set_tab_language(tab_idx: int, language: String) -> void: pass

  ## Sets the metadata value for the tab at index `tab_idx`, which can be retrieved later using `get_tab_metadata`.
  func set_tab_metadata(tab_idx: int, metadata: Variant) -> void: pass

  ## Sets tab title base writing direction.
  func set_tab_text_direction(tab_idx: int, direction: int) -> void: pass

  ## Sets a `title` for the tab at index `tab_idx`.
  func set_tab_title(tab_idx: int, title: String) -> void: pass

  ## Sets a `tooltip` for tab at index `tab_idx`.
  func set_tab_tooltip(tab_idx: int, tooltip: String) -> void: pass

  ## Emitted when the active tab is rearranged via mouse drag. See `drag_to_rearrange_enabled`.
  signal active_tab_rearranged(idx_to: int)

  ## Emitted when a tab's right button is pressed. See `set_tab_button_icon`.
  signal tab_button_pressed(tab: int)

  ## Emitted when switching to another tab.
  signal tab_changed(tab: int)

  ## Emitted when a tab is clicked, even if it is the current tab.
  signal tab_clicked(tab: int)

  ## Emitted when a tab's close button is pressed or, if `close_with_middle_mouse` is `true`, when middle-clicking on a tab.
  signal tab_close_pressed(tab: int)

  ## Emitted when a tab is hovered by the mouse.
  signal tab_hovered(tab: int)

  ## Emitted when a tab is right-clicked.
  signal tab_rmb_clicked(tab: int)

  ## Emitted when a tab is selected via click, directional input, or script, even if it is the current tab.
  signal tab_selected(tab: int)

  ## If `true`, tabs overflowing this node's width will be hidden, displaying two navigation buttons instead. Otherwise, this node's minimum size is updated so that all tabs are visible.
  var clip_tabs: bool

  ## If `true`, middle-clicking on a tab will emit the `tab_close_pressed` signal.
  var close_with_middle_mouse: bool

  ## The index of the current selected tab. A value of `-1` means that no tab is selected and can only be set when `deselect_enabled` is `true` or if all tabs are hidden or disabled.
  var current_tab: int

  ## If `true`, all tabs can be deselected so that no tab is selected. Click on the current tab to deselect it.
  var deselect_enabled: bool

  ## If `true`, tabs can be rearranged with mouse drag.
  var drag_to_rearrange_enabled: bool

  ## Overrides `Control.focus_mode` on `TabBar`. Defaults to `2`.
  var focus_mode: int

  ## Sets the maximum width which all tabs should be limited to. Unlimited if set to `0`.
  var max_tab_width: int

  ## If `true`, the tab offset will be changed to keep the currently selected tab visible.
  var scroll_to_selected: bool

  ## if `true`, the mouse's scroll wheel can be used to navigate the scroll view.
  var scrolling_enabled: bool

  ## If `true`, enables selecting a tab with the right mouse button.
  var select_with_rmb: bool

  ## If `true`, hovering over a tab while dragging something will switch to that tab. Does not have effect when hovering another tab to rearrange. The delay for when this happens is dictated by [theme_item hover_switch_wait_msec].
  var switch_on_drag_hover: bool

  ## The horizontal alignment of the tabs.
  var tab_alignment: int

  ## When the close button will appear on the tabs.
  var tab_close_display_policy: int

  ## The number of tabs currently in the bar.
  var tab_count: int

  ## The sizing strategy used to determine tab widths.
  var tab_sizing: int

  ## If `true`, the tab at `index` is disabled.
  var tab_{index}/disabled: bool

  ## If `true`, the tab at `index` is hidden.
  var tab_{index}/icon: Texture2D

  ## The title text of the tab at `index`.
  var tab_{index}/title: String

  ## The tooltip text of the tab at `index`.
  var tab_{index}/tooltip: String

  ## `TabBar`s with the same rearrange group ID will allow dragging the tabs between them. Enable drag with `drag_to_rearrange_enabled`.
  var tabs_rearrange_group: int

  ## Aligns tabs to the left.
  const ALIGNMENT_LEFT = 0

  ## Aligns tabs in the middle.
  const ALIGNMENT_CENTER = 1

  ## Aligns tabs to the right.
  const ALIGNMENT_RIGHT = 2

  ## Represents the size of the `AlignmentMode` enum.
  const ALIGNMENT_MAX = 3

  ## Size tabs individually according to the size of their content.
  const TAB_SIZING_FIT_CONTENT = 0

  ## Size tabs uniformly, with the widest tab determining the size of all tabs. This may trigger clipping sooner than other sizing modes due to increased tab sizes.
  const TAB_SIZING_UNIFORM = 1

  ## Size tabs individually according to their content, expanding to the full width of the tab bar.
  const TAB_SIZING_JUSTIFY = 2

  ## Size tabs equally, expanding to the full width of the tab bar if there is room, otherwise fall back to `TAB_SIZING_FIT_CONTENT`.
  const TAB_SIZING_EXPAND = 3

  ## Represents the size of the `SizingMode` enum.
  const TAB_SIZING_MAX = 4

  ## Never show the close buttons.
  const CLOSE_BUTTON_SHOW_NEVER = 0

  ## Only show the close button on the currently active tab.
  const CLOSE_BUTTON_SHOW_ACTIVE_ONLY = 1

  ## Show the close button on all tabs.
  const CLOSE_BUTTON_SHOW_ALWAYS = 2

  ## Represents the size of the `CloseButtonDisplayPolicy` enum.
  const CLOSE_BUTTON_MAX = 3
