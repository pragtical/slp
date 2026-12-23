## A reusable group of `VisualShaderNode`s similar to a function in programming.
class VisualShaderGroup extends Resource:

  ## Adds the specified `node` to the group.
  func add_node(node: VisualShaderNode, position: Vector2, id: int) -> void: pass

  ## Attaches the given node to the given frame.
  func attach_node_to_frame(id: int, frame: int) -> void: pass

  ## Returns `true` if the specified nodes and ports can be connected.
  func can_connect_nodes(from_node: int, from_port: int, to_node: int, to_port: int) -> bool: pass

  ## Connects the specified nodes and ports.
  func connect_nodes(from_node: int, from_port: int, to_node: int, to_port: int) -> int: pass

  ## Connects the specified nodes and ports, even if they can't be connected.
  func connect_nodes_forced(from_node: int, from_port: int, to_node: int, to_port: int) -> void: pass

  ## Detaches the given node from the frame it is attached to.
  func detach_node_from_frame(id: int) -> void: pass

  ## Disconnects the specified nodes and ports.
  func disconnect_nodes(from_node: int, from_port: int, to_node: int, to_port: int) -> void: pass

  ## Returns the name of the input port at the given `id`.
  func get_input_port_name(id: int) -> String: pass

  ## Returns the type of the input port at the given `id`.
  func get_input_port_type(id: int) -> int: pass

  ## Returns the shader node instance with the specified `id`.
  func get_node(id: int) -> VisualShaderNode: pass

  ## Returns the list of connected nodes.
  func get_node_connections() -> Dictionary[]: pass

  ## Returns the list of all nodes in the group.
  func get_node_list() -> PackedInt32Array: pass

  ## Returns the position of the specified node within the shader graph.
  func get_node_position(id: int) -> Vector2: pass

  ## Returns the name of the output port at the given `id`.
  func get_output_port_name(id: int) -> String: pass

  ## Returns the type of the output port at the given `id`.
  func get_output_port_type(id: int) -> int: pass

  ## Returns the next valid node ID that can be added to the shader graph.
  func get_valid_node_id() -> int: pass

  ## Inserts an input port at the given `id` with the specified `type` and `name`.
  func insert_input_port(id: int, type: int, name: String) -> String: pass

  ## Inserts an output port at the given `id` with the specified `type` and `name`.
  func insert_output_port(id: int, type: int, name: String) -> String: pass

  ## Returns `true` if the specified node and port connection exists.
  func is_node_connection(from_node: int, from_port: int, to_node: int, to_port: int) -> bool: pass

  ## Moves the input port at index `from` to index `to`. Connections from input nodes inside the group will be updated accordingly.
  func move_input_port(from: int, to: int) -> void: pass

  ## Moves the output port at index `from` to index `to`. Connections to output nodes inside the group will be updated accordingly.
  func move_output_port(from: int, to: int) -> void: pass

  ## Removes the input port at the given `id`.
  func remove_input_port(id: int) -> void: pass

  ## Removes the specified node from the group.
  func remove_node(id: int) -> void: pass

  ## Removes the output port at the given `id`.
  func remove_output_port(id: int) -> void: pass

  ## Replaces the specified node with a node of the new class type.
  func replace_node(id: int, new_class: StringName) -> void: pass

  ## Sets the name of the input port at the given `id`.
  func set_input_port_name(id: int, name: String) -> void: pass

  ## Sets the type of the input port at the given `id`.
  func set_input_port_type(id: int, type: int) -> void: pass

  ## Sets the position of the specified node.
  func set_node_position(id: int, position: Vector2) -> void: pass

  ## Sets the name of the output port at the given `id`.
  func set_output_port_name(id: int, name: String) -> void: pass

  ## Sets the type of the output port at the given `id`.
  func set_output_port_type(id: int, type: int) -> void: pass

  ## The display name of this group. This name is shown as the caption of the `VisualShaderNodeGroup` node in the editor.
  var group_name: String

  ## The number of input ports defined for this group. Shrinking the array removes the trailing ports along with any connections made to them.
  var input_port_count: int

  ## The name of the input port at `index`. It's used as a parameter name in the generated shader function, so it's converted into a valid identifier and made unique within the group.
  var input_port_{index}/name: String

  ## The `VisualShaderNode.PortType` of the input port at `index`.
  var input_port_{index}/type: int

  ## The number of output ports defined for this group. Shrinking the array removes the trailing ports along with any connections made to them.
  var output_port_count: int

  ## The name of the output port at `index`. It's used as a parameter name in the generated shader function, so it's converted into a valid identifier and made unique within the group.
  var output_port_{index}/name: String

  ## The `VisualShaderNode.PortType` of the output port at `index`.
  var output_port_{index}/type: int
