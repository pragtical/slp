## Performs a fused multiply-add operation within the visual shader graph.
class VisualShaderNodeMultiplyAdd extends VisualShaderNode:

  ## A type of operands and returned value.
  var op_type: int

  ## A floating-point scalar type.
  const OP_TYPE_SCALAR = 0

  ## A 2D vector type.
  const OP_TYPE_VECTOR_2D = 1

  ## A 3D vector type.
  const OP_TYPE_VECTOR_3D = 2

  ## A 4D vector type.
  const OP_TYPE_VECTOR_4D = 3

  ## Represents the size of the `OpType` enum.
  const OP_TYPE_MAX = 4
