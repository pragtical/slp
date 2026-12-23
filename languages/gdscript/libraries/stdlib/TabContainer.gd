## A container that creates a tab for each child control, displaying only the active tab's control.
class TabContainer extends Container:

  ## Returns the child `Control` node located at the active tab index.
  func get_current_tab_control() -> Control: pass

  ## Returns the `Popup` node instance if one has been set already with `set_popup`.
  func get_popup() -> Popup: pass

  ## Returns the previously active tab index.
  func get_previous_tab() -> int: pass

  ## Returns the `TabBar` contained in this container.
  func get_tab_bar() -> TabBar: pass

  ## Returns the button icon from the tab at index `tab_idx`.
  func get_tab_button_icon(tab_idx: int) -> Texture2D: pass

  ## Returns the `Control` node from the tab at index `tab_idx`.
  func get_tab_control(tab_idx: int) -> Control: pass

  ## Returns the number of tabs.
  func get_tab_count() -> int: pass

  ## Returns the `Texture2D` for the tab at index `tab_idx` or `null` if the tab has no `Texture2D`.
  func get_tab_icon(tab_idx: int) -> Texture2D: pass

  ## Returns the maximum allowed width of the icon for the tab at index `tab_idx`.
  func get_tab_icon_max_width(tab_idx: int) -> int: pass

  ## Returns the index of the tab at local coordinates `point`. Returns `-1` if the point is outside the control boundaries or if there's no tab at the queried position.
  func get_tab_idx_at_point(point: Vector2) -> int: pass

  ## Returns the index of the tab tied to the given `control`. The control must be a child of the `TabContainer`.
  func get_tab_idx_from_control(control: Control) -> int: pass

  ## Returns the metadata value set to the tab at index `tab_idx` using `set_tab_metadata`. If no metadata was previously set, returns `null` by default.
  func get_tab_metadata(tab_idx: int) -> Variant: pass

  ## Returns the title of the tab at index `tab_idx`. Tab titles default to the name of the indexed child node, but this can be overridden with `set_tab_title`.
  func get_tab_title(tab_idx: int) -> String: pass

  ## Returns the tooltip text of the tab at index `tab_idx`.
  func get_tab_tooltip(tab_idx: int) -> String: pass

  ## Returns `true` if the tab at index `tab_idx` is disabled.
  func is_tab_disabled(tab_idx: int) -> bool: pass

  ## Returns `true` if the tab at index `tab_idx` is hidden.
  func is_tab_hidden(tab_idx: int) -> bool: pass

  ## Selects the first available tab with greater index than the currently selected. Returns `true` if tab selection changed.
  func select_next_available() -> bool: pass

  ## Selects the first available tab with lower index than the currently selected. Returns `true` if tab selection changed.
  func select_previous_available() -> bool: pass

  ## If set on a `Popup` node instance, a popup menu icon appears in the top-right corner of the `TabContainer` (setting it to `null` will make it go away). Clicking it will expand the `Popup` node.
  func set_popup(popup: Node) -> void: pass

  ## Sets the button icon from the tab at index `tab_idx`.
  func set_tab_button_icon(tab_idx: int, icon: Texture2D) -> void: pass

  ## If `disabled` is `true`, disables the tab at index `tab_idx`, making it non-interactable.
  func set_tab_disabled(tab_idx: int, disabled: bool) -> void: pass

  ## If `hidden` is `true`, hides the tab at index `tab_idx`, making it disappear from the tab area.
  func set_tab_hidden(tab_idx: int, hidden: bool) -> void: pass

  ## Sets an icon for the tab at index `tab_idx`.
  func set_tab_icon(tab_idx: int, icon: Texture2D) -> void: pass

  ## Sets the maximum allowed width of the icon for the tab at index `tab_idx`. This limit is applied on top of the default size of the icon and on top of [theme_item icon_max_width]. The height is adjusted according to the icon's ratio.
  func set_tab_icon_max_width(tab_idx: int, width: int) -> void: pass

  ## Sets the metadata value for the tab at index `tab_idx`, which can be retrieved later using `get_tab_metadata`.
  func set_tab_metadata(tab_idx: int, metadata: Variant) -> void: pass

  ## Sets a custom title for the tab at index `tab_idx` (tab titles default to the name of the indexed child node). Set it back to the child's name to make the tab default to it again.
  func set_tab_title(tab_idx: int, title: String) -> void: pass

  ## Sets a custom tooltip text for tab at index `tab_idx`.
  func set_tab_tooltip(tab_idx: int, tooltip: String) -> void: pass

  ## Emitted when the active tab is rearranged via mouse drag. See `drag_to_rearrange_enabled`.
  signal active_tab_rearranged(idx_to: int)

  ## Emitted when the `TabContainer`'s `Popup` button is clicked. See `set_popup` for details.
  signal pre_popup_pressed()

  ## Emitted when the user clicks on the button icon on this tab.
  signal tab_button_pressed(tab: int)

  ## Emitted when switching to another tab.
  signal tab_changed(tab: int)

  ## Emitted when a tab is clicked, even if it is the current tab.
  signal tab_clicked(tab: int)

  ## Emitted when a tab is hovered by the mouse.
  signal tab_hovered(tab: int)

  ## Emitted when a tab is selected via click, directional input, or script, even if it is the current tab.
  signal tab_selected(tab: int)

  ## This doesn't do anything.
  var all_tabs_in_front: bool

  ## If `true`, tabs overflowing this node's width will be hidden, displaying two navigation buttons instead. Otherwise, this node's minimum size is updated so that all tabs are visible.
  var clip_tabs: bool

  ## The current tab index. When set, this index's `Control` node's `visible` property is set to `true` and all others are set to `false`.
  var current_tab: int

  ## If `true`, all tabs can be deselected so that no tab is selected. Click on the `current_tab` to deselect it.
  var deselect_enabled: bool

  ## If `true`, tabs can be rearranged with mouse drag.
  var drag_to_rearrange_enabled: bool

  ## If `true`, hovering over a tab while dragging something will switch to that tab. Does not have effect when hovering another tab to rearrange.
  var switch_on_drag_hover: bool

  ## The position at which tabs will be placed.
  var tab_alignment: int

  ## The focus access mode for the internal `TabBar` node.
  var tab_focus_mode: int

  ## The sizing strategy used to determine tab widths.
  var tab_sizing: int

  ## If `true`, the tab at `index` is disabled.
  var tab_{index}/disabled: bool

  ## If `true`, the tab at `index` is hidden.
  var tab_{index}/hidden: bool

  ## The title text of the tab at `index`.
  var tab_{index}/icon: Texture2D

  ## The tooltip text of the tab at `index`.
  var tab_{index}/title: String

  ## The horizontal alignment of the tabs.
  var tabs_position: int

  ## `TabContainer`s with the same rearrange group ID will allow dragging the tabs between them. Enable drag with `drag_to_rearrange_enabled`.
  var tabs_rearrange_group: int

  ## If `true`, tabs are visible. If `false`, tabs' content and titles are hidden.
  var tabs_visible: bool

  ## If `true`, child `Control` nodes that are hidden have their minimum size take into account in the total, instead of only the currently visible one.
  var use_hidden_tabs_for_min_size: bool

  ## Places the tab bar at the top.
  const POSITION_TOP = 0

  ## Places the tab bar at the bottom. The tab bar's `StyleBox` will be flipped vertically.
  const POSITION_BOTTOM = 1

  ## Represents the size of the `TabPosition` enum.
  const POSITION_MAX = 2
