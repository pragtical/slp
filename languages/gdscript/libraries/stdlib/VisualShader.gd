## A custom shader program with a visual editor.
class VisualShader extends Shader:

  ## Adds the specified `node` to the shader.
  func add_node(type: int, node: VisualShaderNode, position: Vector2, id: int) -> void: pass

  ## Adds a new varying value node to the shader.
  func add_varying(name: String, mode: int, type: int) -> void: pass

  ## Attaches the given node to the given frame.
  func attach_node_to_frame(type: int, id: int, frame: int) -> void: pass

  ## Returns `true` if the specified nodes and ports can be connected together.
  func can_connect_nodes(type: int, from_node: int, from_port: int, to_node: int, to_port: int) -> bool: pass

  ## Connects the specified nodes and ports.
  func connect_nodes(type: int, from_node: int, from_port: int, to_node: int, to_port: int) -> int: pass

  ## Connects the specified nodes and ports, even if they can't be connected. Such connection is invalid and will not function properly.
  func connect_nodes_forced(type: int, from_node: int, from_port: int, to_node: int, to_port: int) -> void: pass

  ## Detaches the given node from the frame it is attached to.
  func detach_node_from_frame(type: int, id: int) -> void: pass

  ## Connects the specified nodes and ports.
  func disconnect_nodes(type: int, from_node: int, from_port: int, to_node: int, to_port: int) -> void: pass

  ## Returns the shader node instance with specified `type` and `id`.
  func get_node(type: int, id: int) -> VisualShaderNode: pass

  ## Returns the list of connected nodes with the specified type.
  func get_node_connections(type: int) -> Dictionary[]: pass

  ## Returns the list of all nodes in the shader with the specified type.
  func get_node_list(type: int) -> PackedInt32Array: pass

  ## Returns the position of the specified node within the shader graph.
  func get_node_position(type: int, id: int) -> Vector2: pass

  ## Returns next valid node ID that can be added to the shader graph.
  func get_valid_node_id(type: int) -> int: pass

  ## Returns `true` if the shader has a varying with the given `name`.
  func has_varying(name: String) -> bool: pass

  ## Returns `true` if the specified node and port connection exists.
  func is_node_connection(type: int, from_node: int, from_port: int, to_node: int, to_port: int) -> bool: pass

  ## Removes the specified node from the shader.
  func remove_node(type: int, id: int) -> void: pass

  ## Removes a varying value node with the given `name`. Prints an error if a node with this name is not found.
  func remove_varying(name: String) -> void: pass

  ## Replaces the specified node with a node of new class type.
  func replace_node(type: int, id: int, new_class: StringName) -> void: pass

  ## Sets the mode of this shader.
  func set_mode(mode: int) -> void: pass

  ## Sets the position of the specified node.
  func set_node_position(type: int, id: int, position: Vector2) -> void: pass

  ## Deprecated.
  var graph_offset: Vector2

  ## A vertex shader, operating on vertices.
  const TYPE_VERTEX = 0

  ## A fragment shader, operating on fragments (pixels).
  const TYPE_FRAGMENT = 1

  ## A shader for light calculations.
  const TYPE_LIGHT = 2

  ## A function for the "start" stage of particle shader.
  const TYPE_START = 3

  ## A function for the "process" stage of particle shader.
  const TYPE_PROCESS = 4

  ## A function for the "collide" stage (particle collision handler) of particle shader.
  const TYPE_COLLIDE = 5

  ## A function for the "start" stage of particle shader, with customized output.
  const TYPE_START_CUSTOM = 6

  ## A function for the "process" stage of particle shader, with customized output.
  const TYPE_PROCESS_CUSTOM = 7

  ## A shader for 3D environment's sky.
  const TYPE_SKY = 8

  ## A compute shader that runs for each froxel of the volumetric fog map.
  const TYPE_FOG = 9

  ## A shader used to process blit calls to a DrawableTexture.
  const TYPE_TEXTURE_BLIT = 10

  ## Represents the size of the `Type` enum.
  const TYPE_MAX = 11

  ## Varying is passed from `Vertex` function to `Fragment` and `Light` functions.
  const VARYING_MODE_VERTEX_TO_FRAG_LIGHT = 0

  ## Varying is passed from `Fragment` function to `Light` function.
  const VARYING_MODE_FRAG_TO_LIGHT = 1

  ## Represents the size of the `VaryingMode` enum.
  const VARYING_MODE_MAX = 2

  ## Varying is of type `float`.
  const VARYING_TYPE_FLOAT = 0

  ## Varying is of type `int`.
  const VARYING_TYPE_INT = 1

  ## Varying is of type unsigned `int`.
  const VARYING_TYPE_UINT = 2

  ## Varying is of type `Vector2`.
  const VARYING_TYPE_VECTOR_2D = 3

  ## Varying is of type `Vector3`.
  const VARYING_TYPE_VECTOR_3D = 4

  ## Varying is of type `Vector4`.
  const VARYING_TYPE_VECTOR_4D = 5

  ## Varying is of type `bool`.
  const VARYING_TYPE_BOOLEAN = 6

  ## Varying is of type `Transform3D`.
  const VARYING_TYPE_TRANSFORM = 7

  ## Represents the size of the `VaryingType` enum.
  const VARYING_TYPE_MAX = 8

  ## Indicates an invalid `VisualShader` node.
  const NODE_ID_INVALID = -1

  ## Indicates an output node of `VisualShader`.
  const NODE_ID_OUTPUT = 0
