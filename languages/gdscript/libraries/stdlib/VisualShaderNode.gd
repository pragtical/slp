## Base class for `VisualShader` nodes. Not related to scene nodes.
class VisualShaderNode extends Resource:

  ## Clears the default input ports value.
  func clear_default_input_values() -> void: pass

  ## Returns the input port which should be connected by default when this node is created as a result of dragging a connection from an existing node to the empty space on the graph.
  func get_default_input_port(type: int) -> int: pass

  ## Returns an `Array` containing default values for all of the input ports of the node in the form `[index0, value0, index1, value1, ...]`.
  func get_default_input_values() -> Array: pass

  ## Returns the default value of the input `port`.
  func get_input_port_default_value(port: int) -> Variant: pass

  ## Removes the default value of the input `port`.
  func remove_input_port_default_value(port: int) -> void: pass

  ## Sets the default input ports values using an `Array` of the form `[index0, value0, index1, value1, ...]`. For example: `[0, Vector3(0, 0, 0), 1, Vector3(0, 0, 0)]`.
  func set_default_input_values(values: Array) -> void: pass

  ## Sets the default `value` for the selected input `port`.
  func set_input_port_default_value(port: int, value: Variant, prev_value: Variant = null) -> void: pass

  ## Represents the index of the frame this node is linked to. If set to `-1` the node is not linked to any frame.
  var linked_parent_graph_frame: int

  ## Sets the output port index which will be showed for preview. If set to `-1` no port will be open for preview.
  var output_port_for_preview: int

  ## Floating-point scalar. Translated to [code skip-lint]float[/code] type in shader code.
  const PORT_TYPE_SCALAR = 0

  ## Integer scalar. Translated to [code skip-lint]int[/code] type in shader code.
  const PORT_TYPE_SCALAR_INT = 1

  ## Unsigned integer scalar. Translated to [code skip-lint]uint[/code] type in shader code.
  const PORT_TYPE_SCALAR_UINT = 2

  ## 2D vector of floating-point values. Translated to [code skip-lint]vec2[/code] type in shader code.
  const PORT_TYPE_VECTOR_2D = 3

  ## 3D vector of floating-point values. Translated to [code skip-lint]vec3[/code] type in shader code.
  const PORT_TYPE_VECTOR_3D = 4

  ## 4D vector of floating-point values. Translated to [code skip-lint]vec4[/code] type in shader code.
  const PORT_TYPE_VECTOR_4D = 5

  ## Boolean type. Translated to [code skip-lint]bool[/code] type in shader code.
  const PORT_TYPE_BOOLEAN = 6

  ## Transform type. Translated to [code skip-lint]mat4[/code] type in shader code.
  const PORT_TYPE_TRANSFORM = 7

  ## Sampler type. Translated to reference of sampler uniform in shader code. Can only be used for input ports in non-uniform nodes.
  const PORT_TYPE_SAMPLER = 8

  ## Represents the size of the `PortType` enum.
  const PORT_TYPE_MAX = 9
