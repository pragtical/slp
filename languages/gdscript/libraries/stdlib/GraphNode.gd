## A container with connection ports, representing a node in a `GraphEdit`.
class GraphNode extends GraphElement:
  ## Engine callback for draw port in `GraphNode`. Implement this hook in the backend to respond to the engine request.
  func _draw_port(slot_index: int, position: Vector2i, left: bool, color: Color) -> void: pass

  ## Disables all slots of the GraphNode. This will remove all input/output ports from the GraphNode.
  func clear_all_slots() -> void: pass

  ## Disables the slot with the given `slot_index`. This will remove the corresponding input and output port from the GraphNode.
  func clear_slot(slot_index: int) -> void: pass

  ## Returns the `Color` of the input port with the given `port_idx`.
  func get_input_port_color(port_idx: int) -> Color: pass

  ## Returns the number of slots with an enabled input port.
  func get_input_port_count() -> int: pass

  ## Returns the position of the input port with the given `port_idx`.
  func get_input_port_position(port_idx: int) -> Vector2: pass

  ## Returns the corresponding slot index of the input port with the given `port_idx`.
  func get_input_port_slot(port_idx: int) -> int: pass

  ## Returns the type of the input port with the given `port_idx`.
  func get_input_port_type(port_idx: int) -> int: pass

  ## Returns the `Color` of the output port with the given `port_idx`.
  func get_output_port_color(port_idx: int) -> Color: pass

  ## Returns the number of slots with an enabled output port.
  func get_output_port_count() -> int: pass

  ## Returns the position of the output port with the given `port_idx`.
  func get_output_port_position(port_idx: int) -> Vector2: pass

  ## Returns the corresponding slot index of the output port with the given `port_idx`.
  func get_output_port_slot(port_idx: int) -> int: pass

  ## Returns the type of the output port with the given `port_idx`.
  func get_output_port_type(port_idx: int) -> int: pass

  ## Returns the left (input) `Color` of the slot with the given `slot_index`.
  func get_slot_color_left(slot_index: int) -> Color: pass

  ## Returns the right (output) `Color` of the slot with the given `slot_index`.
  func get_slot_color_right(slot_index: int) -> Color: pass

  ## Returns the left (input) custom `Texture2D` of the slot with the given `slot_index`.
  func get_slot_custom_icon_left(slot_index: int) -> Texture2D: pass

  ## Returns the right (output) custom `Texture2D` of the slot with the given `slot_index`.
  func get_slot_custom_icon_right(slot_index: int) -> Texture2D: pass

  ## Returns the left (input) metadata of the slot with the given `slot_index`.
  func get_slot_metadata_left(slot_index: int) -> Variant: pass

  ## Returns the right (output) metadata of the slot with the given `slot_index`.
  func get_slot_metadata_right(slot_index: int) -> Variant: pass

  ## Returns the left (input) type of the slot with the given `slot_index`.
  func get_slot_type_left(slot_index: int) -> int: pass

  ## Returns the right (output) type of the slot with the given `slot_index`.
  func get_slot_type_right(slot_index: int) -> int: pass

  ## Returns the `HBoxContainer` used for the title bar, only containing a `Label` for displaying the title by default. This can be used to add custom controls to the title bar such as option or close buttons.
  func get_titlebar_hbox() -> HBoxContainer: pass

  ## Returns `true` if the background `StyleBox` of the slot with the given `slot_index` is drawn.
  func is_slot_draw_stylebox(slot_index: int) -> bool: pass

  ## Returns `true` if left (input) side of the slot with the given `slot_index` is enabled.
  func is_slot_enabled_left(slot_index: int) -> bool: pass

  ## Returns `true` if right (output) side of the slot with the given `slot_index` is enabled.
  func is_slot_enabled_right(slot_index: int) -> bool: pass

  ## Sets properties of the slot with the given `slot_index`.
  func set_slot(slot_index: int, enable_left_port: bool, type_left: int, color_left: Color, enable_right_port: bool, type_right: int, color_right: Color, custom_icon_left: Texture2D = null, custom_icon_right: Texture2D = null, draw_stylebox: bool = true) -> void: pass

  ## Sets the `Color` of the left (input) side of the slot with the given `slot_index` to `color`.
  func set_slot_color_left(slot_index: int, color: Color) -> void: pass

  ## Sets the `Color` of the right (output) side of the slot with the given `slot_index` to `color`.
  func set_slot_color_right(slot_index: int, color: Color) -> void: pass

  ## Sets the custom `Texture2D` of the left (input) side of the slot with the given `slot_index` to `custom_icon`.
  func set_slot_custom_icon_left(slot_index: int, custom_icon: Texture2D) -> void: pass

  ## Sets the custom `Texture2D` of the right (output) side of the slot with the given `slot_index` to `custom_icon`.
  func set_slot_custom_icon_right(slot_index: int, custom_icon: Texture2D) -> void: pass

  ## Toggles the background `StyleBox` of the slot with the given `slot_index`.
  func set_slot_draw_stylebox(slot_index: int, enable: bool) -> void: pass

  ## Toggles the left (input) side of the slot with the given `slot_index`. If `enable` is `true`, a port will appear on the left side and the slot will be able to be connected from this side.
  func set_slot_enabled_left(slot_index: int, enable: bool) -> void: pass

  ## Toggles the right (output) side of the slot with the given `slot_index`. If `enable` is `true`, a port will appear on the right side and the slot will be able to be connected from this side.
  func set_slot_enabled_right(slot_index: int, enable: bool) -> void: pass

  ## Sets the custom metadata for the left (input) side of the slot with the given `slot_index` to `value`.
  func set_slot_metadata_left(slot_index: int, value: Variant) -> void: pass

  ## Sets the custom metadata for the right (output) side of the slot with the given `slot_index` to `value`.
  func set_slot_metadata_right(slot_index: int, value: Variant) -> void: pass

  ## Sets the left (input) type of the slot with the given `slot_index` to `type`. If the value is negative, all connections will be disallowed to be created via user inputs.
  func set_slot_type_left(slot_index: int, type: int) -> void: pass

  ## Sets the right (output) type of the slot with the given `slot_index` to `type`. If the value is negative, all connections will be disallowed to be created via user inputs.
  func set_slot_type_right(slot_index: int, type: int) -> void: pass

  ## Emitted when any slot's size might have changed.
  signal slot_sizes_changed()

  ## Emitted when any GraphNode's slot is updated.
  signal slot_updated(slot_index: int)

  ## Overrides `Control.focus_mode` on `GraphNode`. Defaults to `3`.
  var focus_mode: int

  ## If `true`, you can connect ports with different types, even if the connection was not explicitly allowed in the parent `GraphEdit`.
  var ignore_invalid_connection_type: bool

  ## Overrides `Control.mouse_filter` on `GraphNode`. Defaults to `0`.
  var mouse_filter: int

  ## Determines how connection slots can be focused.
  var slots_focus_mode: int

  ## The text displayed in the GraphNode's title bar.
  var title: String
