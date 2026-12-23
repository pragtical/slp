## Clamps a value within the visual shader graph.
class VisualShaderNodeClamp extends VisualShaderNode:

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

  ## Represents the size of the `OpType` enum.
  const OP_TYPE_MAX = 6
