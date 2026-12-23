## A selector function for use within the visual shader graph.
class VisualShaderNodeSwitch extends VisualShaderNode:

  ## A type of operands and returned value.
  var op_type: int

  ## A floating-point scalar.
  const OP_TYPE_FLOAT = 0

  ## An integer scalar.
  const OP_TYPE_INT = 1

  ## An unsigned integer scalar.
  const OP_TYPE_UINT = 2

  ## A 2D vector type.
  const OP_TYPE_VECTOR_2D = 3

  ## A 3D vector type.
  const OP_TYPE_VECTOR_3D = 4

  ## A 4D vector type.
  const OP_TYPE_VECTOR_4D = 5

  ## A boolean type.
  const OP_TYPE_BOOLEAN = 6

  ## A transform type.
  const OP_TYPE_TRANSFORM = 7

  ## Represents the size of the `OpType` enum.
  const OP_TYPE_MAX = 8
