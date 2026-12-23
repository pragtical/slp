## Base class for all GUI controls. Adapts its position and size based on its parent control.
class Control extends CanvasItem:

  ## Return the description of the keyboard shortcuts and other contextual help for this control.
  func _accessibility_get_contextual_info() -> String: pass

  ## Godot calls this method to test if `data` from a control's `_get_drag_data` can be dropped at `at_position`. `at_position` is local to this control.
  func _can_drop_data(at_position: Vector2, data: Variant) -> bool: pass

  ## Godot calls this method to pass you the `data` from a control's `_get_drag_data` result. Godot first calls `_can_drop_data` to test if `data` is allowed to drop at `at_position` where `at_position` is local to this control.
  func _drop_data(at_position: Vector2, data: Variant) -> void: pass

  ## Override this method to return a human-readable description of the position of the child `node` in the custom container, added to the `accessibility_name`.
  func _get_accessibility_container_name(node: Node) -> String: pass

  ## Virtual method to be implemented by the user. Returns the cursor shape for the position `at_position` in the control's local coordinates, which will typically be used while hovering over this control. See `get_cursor_shape`.
  func _get_cursor_shape(at_position: Vector2) -> int: pass

  ## Godot calls this method to get data that can be dragged and dropped onto controls that expect drop data. Returns `null` if there is no data to drag. Controls that want to receive drop data should implement `_can_drop_data` and `_drop_data`. `at_position` is local to this control. Drag may be forced with `force_drag`.
  func _get_drag_data(at_position: Vector2) -> Variant: pass

  ## Virtual method to be implemented by the user. Returns the maximum size for this control. Alternative to `custom_maximum_size` for controlling maximum size via code. The actual maximum size will be the max value of these two (in each axis separately).
  func _get_maximum_size() -> Vector2: pass

  ## Virtual method to be implemented by the user. Returns the minimum size for this control. Alternative to `custom_minimum_size` for controlling minimum size via code. The actual minimum size will be the max value of these two (in each axis separately).
  func _get_minimum_size() -> Vector2: pass

  ## Virtual method to be implemented by the user. Returns the tooltip text for the position `at_position` in the control's local coordinates, which will typically appear when the cursor is resting over this control. See `get_tooltip`.
  func _get_tooltip(at_position: Vector2) -> String: pass

  ## Return the auto-translation mode at the given `at_position`. If not implemented, the `tooltip_auto_translate_mode` property will be used instead.
  func _get_tooltip_auto_translate_mode_at(at_position: Vector2) -> int: pass

  ## Virtual method to be implemented by the user. Override this method to handle and accept inputs on UI elements. See also `accept_event`.
  func _gui_input(event: InputEvent) -> void: pass

  ## Virtual method to be implemented by the user. Returns whether the given `point` is inside this control.
  func _has_point(point: Vector2) -> bool: pass

  ## Virtual method to be implemented by the user. Returns a `Control` node that should be used as a tooltip instead of the default one. `for_text` is the return value of `get_tooltip`.
  func _make_custom_tooltip(for_text: String) -> Object: pass

  ## User defined BiDi algorithm override function.
  func _structured_text_parser(args: Array, text: String) -> Vector3i[]: pass

  ## Marks an input event as handled. Once you accept an input event, it stops propagating, even to nodes listening to `Node._unhandled_input` or `Node._unhandled_key_input`.
  func accept_event() -> void: pass

  ## Starts drag-and-drop operation without using a mouse.
  func accessibility_drag() -> void: pass

  ## Ends drag-and-drop operation without using a mouse.
  func accessibility_drop() -> void: pass

  ## Creates a local override for a theme `Color` with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_color_override`.
  func add_theme_color_override(name: StringName, color: Color) -> void: pass

  ## Creates a local override for a theme constant with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_constant_override`.
  func add_theme_constant_override(name: StringName, constant: int) -> void: pass

  ## Creates a local override for a theme `Font` with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_font_override`.
  func add_theme_font_override(name: StringName, font: Font) -> void: pass

  ## Creates a local override for a theme font size with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_font_size_override`.
  func add_theme_font_size_override(name: StringName, font_size: int) -> void: pass

  ## Creates a local override for a theme icon with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_icon_override`.
  func add_theme_icon_override(name: StringName, texture: Texture2D) -> void: pass

  ## Creates a local override for a theme sound with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_sound_override`.
  func add_theme_sound_override(name: StringName, audio: AudioStream) -> void: pass

  ## Creates a local override for a theme `StyleBox` with the specified `name`. Local overrides always take precedence when fetching theme items for the control. An override can be removed with `remove_theme_stylebox_override`.
  func add_theme_stylebox_override(name: StringName, stylebox: StyleBox) -> void: pass

  ## Prevents `*_theme_*_override` methods from emitting `NOTIFICATION_THEME_CHANGED` until `end_bulk_theme_override` is called.
  func begin_bulk_theme_override() -> void: pass

  ## Ends a bulk theme override update. See `begin_bulk_theme_override`.
  func end_bulk_theme_override() -> void: pass

  ## Finds the next (below in the tree) `Control` that can receive the focus.
  func find_next_valid_focus() -> Control: pass

  ## Finds the previous (above in the tree) `Control` that can receive the focus.
  func find_prev_valid_focus() -> Control: pass

  ## Finds the next `Control` that can receive the focus on the specified `Side`.
  func find_valid_focus_neighbor(side: int) -> Control: pass

  ## Forces drag and bypasses `_get_drag_data` and `set_drag_preview` by passing `data` and `preview`. Drag will start even if the mouse is neither over nor pressed on this control.
  func force_drag(data: Variant, preview: Control) -> void: pass

  ## Returns the anchor for the specified `Side`. A getter method for `anchor_bottom`, `anchor_left`, `anchor_right` and `anchor_top`.
  func get_anchor(side: int) -> float: pass

  ## Returns `offset_left` and `offset_top`. See also `position`.
  func get_begin() -> Vector2: pass

  ## Returns the bound value of `get_combined_minimum_size` by `get_combined_maximum_size`.
  func get_bound_minimum_size() -> Vector2: pass

  ## Returns the combined maximum size from `custom_maximum_size` and `get_maximum_size`, as well as the `custom_maximum_size` of this node's parent if it is a Control node with `propagate_maximum_size` set to `true`.
  func get_combined_maximum_size() -> Vector2: pass

  ## Returns the combined minimum size from `custom_minimum_size` and `get_minimum_size`.
  func get_combined_minimum_size() -> Vector2: pass

  ## Returns the combined value of `pivot_offset` and `pivot_offset_ratio`, in pixels. The ratio is multiplied by the control's size.
  func get_combined_pivot_offset() -> Vector2: pass

  ## Returns the mouse cursor shape for this control when hovered over `at_position` in local coordinates. For most controls, this is the same as `mouse_default_cursor_shape`, but some built-in controls implement more complex logic.
  func get_cursor_shape(at_position: Vector2 = Vector2(0, 0)) -> int: pass

  ## Returns `offset_right` and `offset_bottom`.
  func get_end() -> Vector2: pass

  ## Returns the `focus_mode`, but takes the `focus_behavior_recursive` into account. If `focus_behavior_recursive` is set to `FOCUS_BEHAVIOR_DISABLED`, or it is set to `FOCUS_BEHAVIOR_INHERITED` and its ancestor is set to `FOCUS_BEHAVIOR_DISABLED`, then this returns `FOCUS_NONE`.
  func get_focus_mode_with_override() -> int: pass

  ## Returns the focus neighbor for the specified `Side`. A getter method for `focus_neighbor_bottom`, `focus_neighbor_left`, `focus_neighbor_right` and `focus_neighbor_top`.
  func get_focus_neighbor(side: int) -> NodePath: pass

  ## Returns the position and size of the control relative to the containing canvas. See `global_position` and `size`.
  func get_global_rect() -> Rect2: pass

  ## Returns the maximum size for this control. See `custom_maximum_size`.
  func get_maximum_size() -> Vector2: pass

  ## Returns the minimum size for this control. See `custom_minimum_size`.
  func get_minimum_size() -> Vector2: pass

  ## Returns the `mouse_filter`, but takes the `mouse_behavior_recursive` into account. If `mouse_behavior_recursive` is set to `MOUSE_BEHAVIOR_DISABLED`, or it is set to `MOUSE_BEHAVIOR_INHERITED` and its ancestor is set to `MOUSE_BEHAVIOR_DISABLED`, then this returns `MOUSE_FILTER_IGNORE`.
  func get_mouse_filter_with_override() -> int: pass

  ## Returns the offset for the specified `Side`. A getter method for `offset_bottom`, `offset_left`, `offset_right` and `offset_top`.
  func get_offset(offset: int) -> float: pass

  ## Returns the width/height occupied in the parent control.
  func get_parent_area_size() -> Vector2: pass

  ## Returns the parent control node.
  func get_parent_control() -> Control: pass

  ## Returns the position and size of the control in the coordinate system of the containing node. See `position`, `scale` and `size`.
  func get_rect() -> Rect2: pass

  ## Returns the position of this `Control` in global screen coordinates (i.e. taking window position into account). Mostly useful for editor plugins.
  func get_screen_position() -> Vector2: pass

  ## Returns a `Color` from the first matching `Theme` in the tree if that `Theme` has a color item with the specified `name` and `theme_type`. If `theme_type` is omitted the class name of the current control is used as the type, or `theme_type_variation` if it is defined. If the type is a class name its parent classes are also checked, in order of inheritance. If the type is a variation its base types are checked, in order of dependency, then the control's class name and its parent classes are checked.
  func get_theme_color(name: StringName, theme_type: StringName = &"") -> Color: pass

  ## Returns a constant from the first matching `Theme` in the tree if that `Theme` has a constant item with the specified `name` and `theme_type`.
  func get_theme_constant(name: StringName, theme_type: StringName = &"") -> int: pass

  ## Returns the default base scale value from the first matching `Theme` in the tree if that `Theme` has a valid `Theme.default_base_scale` value.
  func get_theme_default_base_scale() -> float: pass

  ## Returns the default font from the first matching `Theme` in the tree if that `Theme` has a valid `Theme.default_font` value.
  func get_theme_default_font() -> Font: pass

  ## Returns the default font size value from the first matching `Theme` in the tree if that `Theme` has a valid `Theme.default_font_size` value.
  func get_theme_default_font_size() -> int: pass

  ## Returns a `Font` from the first matching `Theme` in the tree if that `Theme` has a font item with the specified `name` and `theme_type`.
  func get_theme_font(name: StringName, theme_type: StringName = &"") -> Font: pass

  ## Returns a font size from the first matching `Theme` in the tree if that `Theme` has a font size item with the specified `name` and `theme_type`.
  func get_theme_font_size(name: StringName, theme_type: StringName = &"") -> int: pass

  ## Returns an icon from the first matching `Theme` in the tree if that `Theme` has an icon item with the specified `name` and `theme_type`.
  func get_theme_icon(name: StringName, theme_type: StringName = &"") -> Texture2D: pass

  ## Returns a sound from the first matching `Theme` in the tree if that `Theme` has a sound item with the specified `name` and `theme_type`.
  func get_theme_sound(name: StringName, theme_type: StringName = &"") -> AudioStream: pass

  ## Returns a `StyleBox` from the first matching `Theme` in the tree if that `Theme` has a stylebox item with the specified `name` and `theme_type`.
  func get_theme_stylebox(name: StringName, theme_type: StringName = &"") -> StyleBox: pass

  ## Returns the tooltip text for the position `at_position` in the control's local coordinates, which will typically appear when the cursor is resting over this control. By default, it returns `tooltip_text`.
  func get_tooltip(at_position: Vector2 = Vector2(0, 0)) -> String: pass

  ## Creates an `InputEventMouseButton` that attempts to click the control. If the event is received, the control gains focus.
  func grab_click_focus() -> void: pass

  ## Steal the focus from another control and become the focused control (see `focus_mode`).
  func grab_focus(hide_focus: bool = false) -> void: pass

  ## Returns `true` if this is the current focused control. See `focus_mode`.
  func has_focus(ignore_hidden_focus: bool = false) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a color item with the specified `name` and `theme_type`.
  func has_theme_color(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme `Color` with the specified `name` in this `Control` node.
  func has_theme_color_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a constant item with the specified `name` and `theme_type`.
  func has_theme_constant(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme constant with the specified `name` in this `Control` node.
  func has_theme_constant_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a font item with the specified `name` and `theme_type`.
  func has_theme_font(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme `Font` with the specified `name` in this `Control` node.
  func has_theme_font_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a font size item with the specified `name` and `theme_type`.
  func has_theme_font_size(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme font size with the specified `name` in this `Control` node.
  func has_theme_font_size_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has an icon item with the specified `name` and `theme_type`.
  func has_theme_icon(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme icon with the specified `name` in this `Control` node.
  func has_theme_icon_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a sound item with the specified `name` and `theme_type`.
  func has_theme_sound(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme sound with the specified `name` in this `Control` node.
  func has_theme_sound_override(name: StringName) -> bool: pass

  ## Returns `true` if there is a matching `Theme` in the tree that has a stylebox item with the specified `name` and `theme_type`.
  func has_theme_stylebox(name: StringName, theme_type: StringName = &"") -> bool: pass

  ## Returns `true` if there is a local override for a theme `StyleBox` with the specified `name` in this `Control` node.
  func has_theme_stylebox_override(name: StringName) -> bool: pass

  ## Returns `true` if a drag operation is successful. Alternative to `Viewport.gui_is_drag_successful`.
  func is_drag_successful() -> bool: pass

  ## Returns `true` if the layout is right-to-left. See also `layout_direction`.
  func is_layout_rtl() -> bool: pass

  ## Plays the sound from the `stream` resource non-positionally in the bus specified by the [member ProjectSettings.audio/buses/gui_theme_bus] project setting. Typically, the `stream` resource is obtained using `get_theme_sound`.
  func play_theme_sound(stream: AudioStream) -> void: pass

  ## Give up the focus. No other control will be able to receive input.
  func release_focus() -> void: pass

  ## Removes a local override for a theme `Color` with the specified `name` previously added by `add_theme_color_override` or via the Inspector dock.
  func remove_theme_color_override(name: StringName) -> void: pass

  ## Removes a local override for a theme constant with the specified `name` previously added by `add_theme_constant_override` or via the Inspector dock.
  func remove_theme_constant_override(name: StringName) -> void: pass

  ## Removes a local override for a theme `Font` with the specified `name` previously added by `add_theme_font_override` or via the Inspector dock.
  func remove_theme_font_override(name: StringName) -> void: pass

  ## Removes a local override for a theme font size with the specified `name` previously added by `add_theme_font_size_override` or via the Inspector dock.
  func remove_theme_font_size_override(name: StringName) -> void: pass

  ## Removes a local override for a theme icon with the specified `name` previously added by `add_theme_icon_override` or via the Inspector dock.
  func remove_theme_icon_override(name: StringName) -> void: pass

  ## Removes a local override for a theme sound with the specified `name` previously added by `add_theme_sound_override` or via the Inspector dock.
  func remove_theme_sound_override(name: StringName) -> void: pass

  ## Removes a local override for a theme `StyleBox` with the specified `name` previously added by `add_theme_stylebox_override` or via the Inspector dock.
  func remove_theme_stylebox_override(name: StringName) -> void: pass

  ## Resets the size to `get_combined_minimum_size`. This is equivalent to calling `set_size(Vector2())` (or any size below the minimum).
  func reset_size() -> void: pass

  ## Sets the anchor for the specified `Side` to `anchor`. A setter method for `anchor_bottom`, `anchor_left`, `anchor_right` and `anchor_top`.
  func set_anchor(side: int, anchor: float, keep_offset: bool = false, push_opposite_anchor: bool = true) -> void: pass

  ## Works the same as `set_anchor`, but instead of `keep_offset` argument and automatic update of offset, it allows to set the offset yourself (see `set_offset`).
  func set_anchor_and_offset(side: int, anchor: float, offset: float, push_opposite_anchor: bool = false) -> void: pass

  ## Sets both anchor preset and offset preset. See `set_anchors_preset` and `set_offsets_preset`.
  func set_anchors_and_offsets_preset(preset: int, resize_mode: int = 0, margin: int = 0) -> void: pass

  ## Sets the anchors to a `preset` from `Control.LayoutPreset` enum. This is the code equivalent to using the Layout menu in the 2D editor.
  func set_anchors_preset(preset: int, keep_offsets: bool = false) -> void: pass

  ## Sets `offset_left` and `offset_top` at the same time. Equivalent of changing `position`.
  func set_begin(position: Vector2) -> void: pass

  ## Sets the given callables to be used instead of the control's own drag-and-drop virtual methods. If a callable is empty, its respective virtual method is used as normal.
  func set_drag_forwarding(drag_func: Callable, can_drop_func: Callable, drop_func: Callable) -> void: pass

  ## Shows the given control at the mouse pointer. A good time to call this method is in `_get_drag_data`. The control must not be in the scene tree. You should not free the control, and you should not keep a reference to the control beyond the duration of the drag. It will be deleted automatically after the drag has ended.
  func set_drag_preview(control: Control) -> void: pass

  ## Sets `offset_right` and `offset_bottom` at the same time.
  func set_end(position: Vector2) -> void: pass

  ## Sets the focus neighbor for the specified `Side` to the `Control` at `neighbor` node path. A setter method for `focus_neighbor_bottom`, `focus_neighbor_left`, `focus_neighbor_right` and `focus_neighbor_top`.
  func set_focus_neighbor(side: int, neighbor: NodePath) -> void: pass

  ## Sets the `global_position` to given `position`.
  func set_global_position(position: Vector2, keep_offsets: bool = false) -> void: pass

  ## Sets the offset for the specified `Side` to `offset`. A setter method for `offset_bottom`, `offset_left`, `offset_right` and `offset_top`.
  func set_offset(side: int, offset: float) -> void: pass

  ## Sets the offsets to a `preset` from `Control.LayoutPreset` enum. This is the code equivalent to using the Layout menu in the 2D editor.
  func set_offsets_preset(preset: int, resize_mode: int = 0, margin: int = 0) -> void: pass

  ## Sets the `position` to given `position`.
  func set_position(position: Vector2, keep_offsets: bool = false) -> void: pass

  ## Sets the size (see `size`).
  func set_size(size: Vector2, keep_offsets: bool = false) -> void: pass

  ## Invalidates the maximum size cache in this node and in child nodes with `CanvasItem.top_level` set to `false`. Intended to be used with `get_maximum_size` when the return value is changed. Setting `custom_maximum_size` directly calls this method automatically.
  func update_maximum_size() -> void: pass

  ## Invalidates the minimum size cache in this node and in parent nodes up to top level. Intended to be used with `get_minimum_size` when the return value is changed. Setting `custom_minimum_size` directly calls this method automatically.
  func update_minimum_size() -> void: pass

  ## Moves the mouse cursor to `position`, relative to `position` of this `Control`.
  func warp_mouse(position: Vector2) -> void: pass

  ## Emitted when the node gains focus.
  signal focus_entered()

  ## Emitted when the node loses focus.
  signal focus_exited()

  ## Emitted when the node receives an `InputEvent`.
  signal gui_input(event: InputEvent)

  ## Emitted when the node's maximum size changes.
  signal maximum_size_changed()

  ## Emitted when the node's minimum size changes.
  signal minimum_size_changed()

  ## Emitted when the mouse cursor enters the control's (or any child control's) visible area, that is not occluded behind other Controls or Windows, provided its `mouse_filter` lets the event reach it and regardless if it's currently focused or not.
  signal mouse_entered()

  ## Emitted when the mouse cursor leaves the control's (and all child control's) visible area, that is not occluded behind other Controls or Windows, provided its `mouse_filter` lets the event reach it and regardless if it's currently focused or not.
  signal mouse_exited()

  ## Emitted when the control changes size.
  signal resized()

  ## Emitted when one of the size flags changes. See `size_flags_horizontal` and `size_flags_vertical`.
  signal size_flags_changed()

  ## Emitted when the `NOTIFICATION_THEME_CHANGED` notification is sent.
  signal theme_changed()

  ## The paths to the nodes which are controlled by this node.
  var accessibility_controls_nodes: NodePath[]

  ## The paths to the nodes which are describing this node.
  var accessibility_described_by_nodes: NodePath[]

  ## The human-readable node description that is reported to assistive apps.
  var accessibility_description: String

  ## The paths to the nodes which this node flows into.
  var accessibility_flow_to_nodes: NodePath[]

  ## The paths to the nodes which label this node.
  var accessibility_labeled_by_nodes: NodePath[]

  ## The mode with which a live region updates. A live region is a `Node` that is updated as a result of an external event when the user's focus may be elsewhere.
  var accessibility_live: int

  ## The human-readable node name that is reported to assistive apps.
  var accessibility_name: String

  ## Anchors the bottom edge of the node to the origin, the center, or the end of its parent control. It changes how the bottom offset updates when the node moves or changes size. You can use one of the `Anchor` constants for convenience.
  var anchor_bottom: float

  ## Anchors the left edge of the node to the origin, the center or the end of its parent control. It changes how the left offset updates when the node moves or changes size. You can use one of the `Anchor` constants for convenience.
  var anchor_left: float

  ## Anchors the right edge of the node to the origin, the center or the end of its parent control. It changes how the right offset updates when the node moves or changes size. You can use one of the `Anchor` constants for convenience.
  var anchor_right: float

  ## Anchors the top edge of the node to the origin, the center or the end of its parent control. It changes how the top offset updates when the node moves or changes size. You can use one of the `Anchor` constants for convenience.
  var anchor_top: float

  ## Toggles if any text should automatically change to its translated version depending on the current locale.
  var auto_translate: bool

  ## Enables whether rendering of `CanvasItem` based children should be clipped to this control's rectangle. If `true`, parts of a child which would be visibly outside of this control's rectangle will not be rendered and won't receive input.
  var clip_contents: bool

  ## The maximum size of the node's bounding rectangle. If set to a value greater than or equal to `(0, 0)`, the node's bounding rectangle will never exceed this size. A value below `(0, 0)` means there is no maximum size. This value has priority over `custom_minimum_size` if the two conflict.
  var custom_maximum_size: Vector2

  ## The minimum size of the node's bounding rectangle. If you set it to a value greater than `(0, 0)`, the node's bounding rectangle will always have at least this size. Note that `Control` nodes have their internal minimum size returned by `get_minimum_size`. It depends on the control's contents, like text, textures, or style boxes. The actual minimum size is the maximum value of this property and the internal minimum size (see `get_combined_minimum_size`).
  var custom_minimum_size: Vector2

  ## Determines which controls can be focused together with `focus_mode`. See `get_focus_mode_with_override`. Since the default behavior is `FOCUS_BEHAVIOR_INHERITED`, this can be used to prevent all children controls from getting focused.
  var focus_behavior_recursive: int

  ## Determines which controls can be focused. Only one control can be focused at a time, and the focused control will receive keyboard, gamepad, and mouse events in `_gui_input`. Use `get_focus_mode_with_override` to determine if a control can grab focus, since `focus_behavior_recursive` also affects it. See also `grab_focus`.
  var focus_mode: int

  ## Tells Godot which node it should give focus to if the user presses the down arrow on the keyboard or down on a gamepad by default. You can change the key by editing the [member ProjectSettings.input/ui_down] input action. The node must be a `Control`. If this property is not set, Godot will give focus to the closest `Control` to the bottom of this one.
  var focus_neighbor_bottom: NodePath

  ## Tells Godot which node it should give focus to if the user presses the left arrow on the keyboard or left on a gamepad by default. You can change the key by editing the [member ProjectSettings.input/ui_left] input action. The node must be a `Control`. If this property is not set, Godot will give focus to the closest `Control` to the left of this one.
  var focus_neighbor_left: NodePath

  ## Tells Godot which node it should give focus to if the user presses the right arrow on the keyboard or right on a gamepad by default. You can change the key by editing the [member ProjectSettings.input/ui_right] input action. The node must be a `Control`. If this property is not set, Godot will give focus to the closest `Control` to the right of this one.
  var focus_neighbor_right: NodePath

  ## Tells Godot which node it should give focus to if the user presses the top arrow on the keyboard or top on a gamepad by default. You can change the key by editing the [member ProjectSettings.input/ui_up] input action. The node must be a `Control`. If this property is not set, Godot will give focus to the closest `Control` to the top of this one.
  var focus_neighbor_top: NodePath

  ## Tells Godot which node it should give focus to if the user presses `kbd`Tab[/kbd] on a keyboard by default. You can change the key by editing the [member ProjectSettings.input/ui_focus_next] input action.
  var focus_next: NodePath

  ## Tells Godot which node it should give focus to if the user presses `kbd`Shift + Tab[/kbd] on a keyboard by default. You can change the key by editing the [member ProjectSettings.input/ui_focus_prev] input action.
  var focus_previous: NodePath

  ## The node's global position, relative to the world (usually to the `CanvasLayer`).
  var global_position: Vector2

  ## Controls the direction on the horizontal axis in which the control should grow or shrink if its horizontal size is changed.
  var grow_horizontal: int

  ## Controls the direction on the vertical axis in which the control should grow or shrink if its vertical size is changed.
  var grow_vertical: int

  ## Controls layout direction and text writing direction. Right-to-left layouts are necessary for certain languages (e.g. Arabic and Hebrew). See also `is_layout_rtl`.
  var layout_direction: int

  ## If `true`, automatically converts code line numbers, list indices, `SpinBox` and `ProgressBar` values from the Western Arabic (0..9) to the numeral systems used in current locale.
  var localize_numeral_system: bool

  ## Determines which controls can receive mouse input together with `mouse_filter`. See `get_mouse_filter_with_override`. Since the default behavior is `MOUSE_BEHAVIOR_INHERITED`, this can be used to prevent all children controls from receiving mouse input.
  var mouse_behavior_recursive: int

  ## The default cursor shape for this control. Useful for Godot plugins and applications or games that use the system's mouse cursors.
  var mouse_default_cursor_shape: int

  ## Determines which controls will be able to receive mouse button input events through `_gui_input` and the `mouse_entered`, and `mouse_exited` signals. Also determines how these events should be propagated. See the constants to learn what each does. Use `get_mouse_filter_with_override` to determine if a control can receive mouse input, since `mouse_behavior_recursive` also affects it.
  var mouse_filter: int

  ## When enabled, scroll wheel events processed by `_gui_input` will be passed to the parent control even if `mouse_filter` is set to `MOUSE_FILTER_STOP`.
  var mouse_force_pass_scroll_events: bool

  ## Distance between the node's bottom edge and its parent control, based on `anchor_bottom`.
  var offset_bottom: float

  ## Distance between the node's left edge and its parent control, based on `anchor_left`.
  var offset_left: float

  ## Distance between the node's right edge and its parent control, based on `anchor_right`.
  var offset_right: float

  ## Distance between the node's top edge and its parent control, based on `anchor_top`.
  var offset_top: float

  ## If `true`, applies all offset transform properties. Otherwise, no offset transform is applied and the properties have no effect.
  var offset_transform_enabled: bool

  ## Pivot used by `offset_transform_rotation` and `offset_transform_scale` in absolute units.
  var offset_transform_pivot: Vector2

  ## Same as `offset_transform_pivot` but expressed in units relative to the `Control` `size` where `Vector2(0, 0)` is the top-left corner of this control, and `Vector2(1, 1)` is its bottom-right corner.
  var offset_transform_pivot_ratio: Vector2

  ## Position offset in absolute units. The final offset is the combined value of this property and `offset_transform_position_ratio`.
  var offset_transform_position: Vector2

  ## Same as `offset_transform_position` but expressed in units relative to the `Control` `size` where `Vector2(0, 0)` is the top-left corner of this control, and `Vector2(1, 1)` is its bottom-right corner.
  var offset_transform_position_ratio: Vector2

  ## Rotation offset. The rotation pivot is defined by `offset_transform_pivot` and `offset_transform_pivot_ratio`.
  var offset_transform_rotation: float

  ## Scale offset. The scale pivot is defined by `offset_transform_pivot` and `offset_transform_pivot_ratio`.
  var offset_transform_scale: Vector2

  ## If `true`, the offset transforms is only applied visually and does not affect input. In other words, this Control will still receive input events at its original location before the offset transform is applied.
  var offset_transform_visual_only: bool

  ## Overrides `Node.physics_interpolation_mode` on `Control`. Defaults to `2`.
  var physics_interpolation_mode: int

  ## By default, the node's pivot is its top-left corner. When you change its `rotation` or `scale`, it will rotate or scale around this pivot.
  var pivot_offset: Vector2

  ## Same as `pivot_offset`, but expressed as uniform vector, where `Vector2(0, 0)` is the top-left corner of this control, and `Vector2(1, 1)` is its bottom-right corner. Set this property to `Vector2(0.5, 0.5)` to pivot around this control's center.
  var pivot_offset_ratio: Vector2

  ## The node's position, relative to its containing node. It corresponds to the rectangle's top-left corner. The property is not affected by `pivot_offset`.
  var position: Vector2

  ## If `true`, this Control's children will use the value returned by `get_combined_maximum_size` in their own size calculations.
  var propagate_maximum_size: bool

  ## The node's rotation around its pivot, in radians. See `pivot_offset` to change the pivot's position.
  var rotation: float

  ## Helper property to access `rotation` in degrees instead of radians.
  var rotation_degrees: float

  ## The node's scale, relative to its `size`. Change this property to scale the node around its `pivot_offset`. The Control's tooltip will also scale according to this value.
  var scale: Vector2

  ## The `Node` which must be a parent of the focused `Control` for the shortcut to be activated. If `null`, the shortcut can be activated when any control is focused (a global shortcut). This allows shortcuts to be accepted only when the user has a certain area of the GUI focused.
  var shortcut_context: Node

  ## The size of the node's bounding rectangle, in the node's coordinate system. `Container` nodes update this property automatically.
  var size: Vector2

  ## Tells the parent `Container` nodes how they should resize and place the node on the X axis. Use a combination of the `SizeFlags` constants to change the flags. See the constants to learn what each does.
  var size_flags_horizontal: int

  ## If the node and at least one of its neighbors uses the `SIZE_EXPAND` size flag, the parent `Container` will let it take more or less space depending on this property. If this node has a stretch ratio of 2 and its neighbor a ratio of 1, this node will take two thirds of the available space.
  var size_flags_stretch_ratio: float

  ## Tells the parent `Container` nodes how they should resize and place the node on the Y axis. Use a combination of the `SizeFlags` constants to change the flags. See the constants to learn what each does.
  var size_flags_vertical: int

  ## The `Theme` resource this node and all its `Control` and `Window` children use. If a child node has its own `Theme` resource set, theme items are merged with child's definitions having higher priority.
  var theme: Theme

  ## The name of a theme type variation used by this `Control` to look up its own theme items. When empty, the class name of the node is used (e.g. [code skip-lint]Button[/code] for the `Button` control), as well as the class names of all parent classes (in order of inheritance).
  var theme_type_variation: StringName

  ## Defines if tooltip text should automatically change to its translated version depending on the current locale. Uses the same auto translate mode as this control when set to `Node.AUTO_TRANSLATE_MODE_INHERIT`.
  var tooltip_auto_translate_mode: int

  ## The default tooltip text. The tooltip appears when the user's mouse cursor stays idle over this control for a few moments, provided that the `mouse_filter` property is not `MOUSE_FILTER_IGNORE`. The time required for the tooltip to appear can be changed with the [member ProjectSettings.gui/timers/tooltip_delay_sec] setting.
  var tooltip_text: String

  ## The translation context used when translating this control's displayed text, if it has any. Also used when generating translation templates.
  var translation_context: StringName

  ## The node cannot grab focus. Use with `focus_mode`.
  const FOCUS_NONE = 0

  ## The node can only grab focus on mouse clicks. Use with `focus_mode`.
  const FOCUS_CLICK = 1

  ## The node can grab focus on mouse click, using the arrows and the Tab keys on the keyboard, or using the D-pad buttons on a gamepad. Use with `focus_mode`.
  const FOCUS_ALL = 2

  ## The node can grab focus only when screen reader is active. Use with `focus_mode`.
  const FOCUS_ACCESSIBILITY = 3

  ## Inherits the `focus_behavior_recursive` from the parent control. If there is no parent control, this is the same as `FOCUS_BEHAVIOR_ENABLED`.
  const FOCUS_BEHAVIOR_INHERITED = 0

  ## Prevents the control from getting focused. `get_focus_mode_with_override` will return `FOCUS_NONE`.
  const FOCUS_BEHAVIOR_DISABLED = 1

  ## Allows the control to be focused, depending on the `focus_mode`. This can be used to ignore the parent's `focus_behavior_recursive`. `get_focus_mode_with_override` will return the `focus_mode`.
  const FOCUS_BEHAVIOR_ENABLED = 2

  ## Inherits the `mouse_behavior_recursive` from the parent control. If there is no parent control, this is the same as `MOUSE_BEHAVIOR_ENABLED`.
  const MOUSE_BEHAVIOR_INHERITED = 0

  ## Prevents the control from receiving mouse input. `get_mouse_filter_with_override` will return `MOUSE_FILTER_IGNORE`.
  const MOUSE_BEHAVIOR_DISABLED = 1

  ## Allows the control to receive mouse input, depending on the `mouse_filter`. This can be used to ignore the parent's `mouse_behavior_recursive`. `get_mouse_filter_with_override` will return the `mouse_filter`.
  const MOUSE_BEHAVIOR_ENABLED = 2

  ## Sent when the node changes size. Use `size` to get the new size.
  const NOTIFICATION_RESIZED = 40

  ## Sent when the mouse cursor enters the control's (or any child control's) visible area, that is not occluded behind other Controls or Windows, provided its `mouse_filter` lets the event reach it and regardless if it's currently focused or not.
  const NOTIFICATION_MOUSE_ENTER = 41

  ## Sent when the mouse cursor leaves the control's (and all child control's) visible area, that is not occluded behind other Controls or Windows, provided its `mouse_filter` lets the event reach it and regardless if it's currently focused or not.
  const NOTIFICATION_MOUSE_EXIT = 42

  ## Sent when the mouse cursor enters the control's visible area, that is not occluded behind other Controls or Windows, provided its `mouse_filter` lets the event reach it and regardless if it's currently focused or not.
  const NOTIFICATION_MOUSE_ENTER_SELF = 60

  ## Sent when the mouse cursor leaves the control's visible area, that is not occluded behind other Controls or Windows, provided its `mouse_filter` lets the event reach it and regardless if it's currently focused or not.
  const NOTIFICATION_MOUSE_EXIT_SELF = 61

  ## Sent when the node grabs focus.
  const NOTIFICATION_FOCUS_ENTER = 43

  ## Sent when the node loses focus.
  const NOTIFICATION_FOCUS_EXIT = 44

  ## Sent when the node needs to refresh its theme items. This happens in one of the following cases:
  const NOTIFICATION_THEME_CHANGED = 45

  ## Sent when this node is inside a `ScrollContainer` which has begun being scrolled when dragging the scrollable area with a touch event. This notification is not sent when scrolling by dragging the scrollbar, scrolling with the mouse wheel or scrolling with keyboard/gamepad events.
  const NOTIFICATION_SCROLL_BEGIN = 47

  ## Sent when this node is inside a `ScrollContainer` which has stopped being scrolled when dragging the scrollable area with a touch event. This notification is not sent when scrolling by dragging the scrollbar, scrolling with the mouse wheel or scrolling with keyboard/gamepad events.
  const NOTIFICATION_SCROLL_END = 48

  ## Sent when the control layout direction is changed from LTR or RTL or vice versa. This notification is propagated to child Control nodes as result of a change to `layout_direction`.
  const NOTIFICATION_LAYOUT_DIRECTION_CHANGED = 49

  ## Show the system's arrow mouse cursor when the user hovers the node. Use with `mouse_default_cursor_shape`.
  const CURSOR_ARROW = 0

  ## Show the system's I-beam mouse cursor when the user hovers the node. The I-beam pointer has a shape similar to "I". It tells the user they can highlight or insert text.
  const CURSOR_IBEAM = 1

  ## Show the system's pointing hand mouse cursor when the user hovers the node.
  const CURSOR_POINTING_HAND = 2

  ## Show the system's cross mouse cursor when the user hovers the node.
  const CURSOR_CROSS = 3

  ## Show the system's wait mouse cursor when the user hovers the node. Often an hourglass.
  const CURSOR_WAIT = 4

  ## Show the system's busy mouse cursor when the user hovers the node. Often an arrow with a small hourglass.
  const CURSOR_BUSY = 5

  ## Show the system's drag mouse cursor, often a closed fist or a cross symbol, when the user hovers the node. It tells the user they're currently dragging an item, like a node in the Scene dock.
  const CURSOR_DRAG = 6

  ## Show the system's drop mouse cursor when the user hovers the node. It can be an open hand. It tells the user they can drop an item they're currently grabbing, like a node in the Scene dock.
  const CURSOR_CAN_DROP = 7

  ## Show the system's forbidden mouse cursor when the user hovers the node. Often a crossed circle.
  const CURSOR_FORBIDDEN = 8

  ## Show the system's vertical resize mouse cursor when the user hovers the node. A double-headed vertical arrow. It tells the user they can resize the window or the panel vertically.
  const CURSOR_VSIZE = 9

  ## Show the system's horizontal resize mouse cursor when the user hovers the node. A double-headed horizontal arrow. It tells the user they can resize the window or the panel horizontally.
  const CURSOR_HSIZE = 10

  ## Show the system's window resize mouse cursor when the user hovers the node. The cursor is a double-headed arrow that goes from the bottom left to the top right. It tells the user they can resize the window or the panel both horizontally and vertically.
  const CURSOR_BDIAGSIZE = 11

  ## Show the system's window resize mouse cursor when the user hovers the node. The cursor is a double-headed arrow that goes from the top left to the bottom right, the opposite of `CURSOR_BDIAGSIZE`. It tells the user they can resize the window or the panel both horizontally and vertically.
  const CURSOR_FDIAGSIZE = 12

  ## Show the system's move mouse cursor when the user hovers the node. It shows 2 double-headed arrows at a 90 degree angle. It tells the user they can move a UI element freely.
  const CURSOR_MOVE = 13

  ## Show the system's vertical split mouse cursor when the user hovers the node. On Windows, it's the same as `CURSOR_VSIZE`.
  const CURSOR_VSPLIT = 14

  ## Show the system's horizontal split mouse cursor when the user hovers the node. On Windows, it's the same as `CURSOR_HSIZE`.
  const CURSOR_HSPLIT = 15

  ## Show the system's help mouse cursor when the user hovers the node, a question mark.
  const CURSOR_HELP = 16

  ## Snap all 4 anchors to the top-left of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_TOP_LEFT = 0

  ## Snap all 4 anchors to the top-right of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_TOP_RIGHT = 1

  ## Snap all 4 anchors to the bottom-left of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_BOTTOM_LEFT = 2

  ## Snap all 4 anchors to the bottom-right of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_BOTTOM_RIGHT = 3

  ## Snap all 4 anchors to the center of the left edge of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_CENTER_LEFT = 4

  ## Snap all 4 anchors to the center of the top edge of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_CENTER_TOP = 5

  ## Snap all 4 anchors to the center of the right edge of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_CENTER_RIGHT = 6

  ## Snap all 4 anchors to the center of the bottom edge of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_CENTER_BOTTOM = 7

  ## Snap all 4 anchors to the center of the parent control's bounds. Use with `set_anchors_preset`.
  const PRESET_CENTER = 8

  ## Snap all 4 anchors to the left edge of the parent control. The left offset becomes relative to the left edge and the top offset relative to the top left corner of the node's parent. Use with `set_anchors_preset`.
  const PRESET_LEFT_WIDE = 9

  ## Snap all 4 anchors to the top edge of the parent control. The left offset becomes relative to the top left corner, the top offset relative to the top edge, and the right offset relative to the top right corner of the node's parent. Use with `set_anchors_preset`.
  const PRESET_TOP_WIDE = 10

  ## Snap all 4 anchors to the right edge of the parent control. The right offset becomes relative to the right edge and the top offset relative to the top right corner of the node's parent. Use with `set_anchors_preset`.
  const PRESET_RIGHT_WIDE = 11

  ## Snap all 4 anchors to the bottom edge of the parent control. The left offset becomes relative to the bottom left corner, the bottom offset relative to the bottom edge, and the right offset relative to the bottom right corner of the node's parent. Use with `set_anchors_preset`.
  const PRESET_BOTTOM_WIDE = 12

  ## Snap all 4 anchors to a vertical line that cuts the parent control in half. Use with `set_anchors_preset`.
  const PRESET_VCENTER_WIDE = 13

  ## Snap all 4 anchors to a horizontal line that cuts the parent control in half. Use with `set_anchors_preset`.
  const PRESET_HCENTER_WIDE = 14

  ## Snap all 4 anchors to the respective corners of the parent control. Set all 4 offsets to 0 after you applied this preset and the `Control` will fit its parent control. Use with `set_anchors_preset`.
  const PRESET_FULL_RECT = 15

  ## The control will be resized to its minimum size.
  const PRESET_MODE_MINSIZE = 0

  ## The control's width will not change.
  const PRESET_MODE_KEEP_WIDTH = 1

  ## The control's height will not change.
  const PRESET_MODE_KEEP_HEIGHT = 2

  ## The control's size will not change.
  const PRESET_MODE_KEEP_SIZE = 3

  ## Tells the parent `Container` to align the node with its start, either the top or the left edge. It is mutually exclusive with `SIZE_FILL` and other shrink size flags, but can be used with `SIZE_EXPAND` in some containers. Use with `size_flags_horizontal` and `size_flags_vertical`.
  const SIZE_SHRINK_BEGIN = 0

  ## Tells the parent `Container` to expand the bounds of this node to fill all the available space without pushing any other node. It is mutually exclusive with shrink size flags. Use with `size_flags_horizontal` and `size_flags_vertical`.
  const SIZE_FILL = 1

  ## Tells the parent `Container` to let this node take all the available space on the axis you flag. If multiple neighboring nodes are set to expand, they'll share the space based on their stretch ratio. See `size_flags_stretch_ratio`. Use with `size_flags_horizontal` and `size_flags_vertical`.
  const SIZE_EXPAND = 2

  ## Sets the node's size flags to both fill and expand. See `SIZE_FILL` and `SIZE_EXPAND` for more information.
  const SIZE_EXPAND_FILL = 3

  ## Tells the parent `Container` to center the node in the available space. It is mutually exclusive with `SIZE_FILL` and other shrink size flags, but can be used with `SIZE_EXPAND` in some containers. Use with `size_flags_horizontal` and `size_flags_vertical`.
  const SIZE_SHRINK_CENTER = 4

  ## Tells the parent `Container` to align the node with its end, either the bottom or the right edge. It is mutually exclusive with `SIZE_FILL` and other shrink size flags, but can be used with `SIZE_EXPAND` in some containers. Use with `size_flags_horizontal` and `size_flags_vertical`.
  const SIZE_SHRINK_END = 8

  ## Tells the parent `Container` to use the node's `custom_maximum_size` when doing minimum size calculations. Use with `size_flags_horizontal` and `size_flags_vertical`.
  const SIZE_MAXIMIZE = 16

  ## The control will receive mouse movement input events and mouse button input events if clicked on through `_gui_input`. The control will also receive the `mouse_entered` and `mouse_exited` signals. These events are automatically marked as handled, and they will not propagate further to other controls. This also results in blocking signals in other controls.
  const MOUSE_FILTER_STOP = 0

  ## The control will receive mouse movement input events and mouse button input events if clicked on through `_gui_input`. The control will also receive the `mouse_entered` and `mouse_exited` signals.
  const MOUSE_FILTER_PASS = 1

  ## The control will not receive any mouse movement input events nor mouse button input events through `_gui_input`. The control will also not receive the `mouse_entered` nor `mouse_exited` signals. This will not block other controls from receiving these events or firing the signals. Ignored events will not be handled automatically. If a child has `MOUSE_FILTER_PASS` and an event was passed to this control, the event will further propagate up to the control's parent.
  const MOUSE_FILTER_IGNORE = 2

  ## The control will grow/shrink to the left or top if its size is changed to be larger/smaller than its current size on the respective axis.
  const GROW_DIRECTION_BEGIN = 0

  ## The control will grow/shrink to the right or bottom if its size is changed to be larger/smaller than its current size on the respective axis.
  const GROW_DIRECTION_END = 1

  ## The control will grow/shrink in both directions equally if its size is changed to be larger/smaller than its current size.
  const GROW_DIRECTION_BOTH = 2

  ## Snaps one of the 4 anchor's sides to the origin of the node's `Rect`, in the top left. Use it with one of the `anchor_*` member variables, like `anchor_left`. To change all 4 anchors at once, use `set_anchors_preset`.
  const ANCHOR_BEGIN = 0

  ## Snaps one of the 4 anchor's sides to the end of the node's `Rect`, in the bottom right. Use it with one of the `anchor_*` member variables, like `anchor_left`. To change all 4 anchors at once, use `set_anchors_preset`.
  const ANCHOR_END = 1

  ## Automatic layout direction, determined from the parent control layout direction.
  const LAYOUT_DIRECTION_INHERITED = 0

  ## Automatic layout direction, determined from the current locale. Right-to-left layout direction is automatically used for languages that require it such as Arabic and Hebrew, but only if a valid translation file is loaded for the given language (unless said language is configured as a fallback in [member ProjectSettings.internationalization/locale/fallback]). For all other languages (or if no valid translation file is found by Godot), left-to-right layout direction is used. If using `TextServerFallback` ([member ProjectSettings.internationalization/rendering/text_driver]), left-to-right layout direction is always used regardless of the language. Right-to-left layout direction can also be forced using [member ProjectSettings.internationalization/rendering/force_right_to_left_layout_direction].
  const LAYOUT_DIRECTION_APPLICATION_LOCALE = 1

  ## Left-to-right layout direction.
  const LAYOUT_DIRECTION_LTR = 2

  ## Right-to-left layout direction.
  const LAYOUT_DIRECTION_RTL = 3

  ## Automatic layout direction, determined from the system locale. Right-to-left layout direction is automatically used for languages that require it such as Arabic and Hebrew, but only if a valid translation file is loaded for the given language. For all other languages (or if no valid translation file is found by Godot), left-to-right layout direction is used. If using `TextServerFallback` ([member ProjectSettings.internationalization/rendering/text_driver]), left-to-right layout direction is always used regardless of the language.
  const LAYOUT_DIRECTION_SYSTEM_LOCALE = 4

  ## Represents the size of the `LayoutDirection` enum.
  const LAYOUT_DIRECTION_MAX = 5
  ## Select layout direction locale in `LayoutDirection`. Compare against the named constant when interpreting the returned setting.
  const LAYOUT_DIRECTION_LOCALE = 1

  ## Text writing direction is the same as layout direction.
  const TEXT_DIRECTION_INHERITED = 3

  ## Automatic text writing direction, determined from the current locale and text content.
  const TEXT_DIRECTION_AUTO = 0

  ## Left-to-right text writing direction.
  const TEXT_DIRECTION_LTR = 1

  ## Right-to-left text writing direction.
  const TEXT_DIRECTION_RTL = 2
