## Calculates a SmoothStep function within the visual shader graph.
class VisualShaderNodeSmoothStep extends VisualShaderNode:

  ## A type of operands and returned value.
  var op_type: int

  ## A floating-point scalar type.
  const OP_TYPE_SCALAR = 0

  ## A 2D vector type.
  const OP_TYPE_VECTOR_2D = 1

  ## The `x` port uses a 2D vector type. The first two ports use a floating-point scalar type.
  const OP_TYPE_VECTOR_2D_SCALAR = 2

  ## A 3D vector type.
  const OP_TYPE_VECTOR_3D = 3

  ## The `x` port uses a 3D vector type. The first two ports use a floating-point scalar type.
  const OP_TYPE_VECTOR_3D_SCALAR = 4

  ## A 4D vector type.
  const OP_TYPE_VECTOR_4D = 5

  ## The `a` and `b` ports use a 4D vector type. The `weight` port uses a scalar type.
  const OP_TYPE_VECTOR_4D_SCALAR = 6

  ## Represents the size of the `OpType` enum.
  const OP_TYPE_MAX = 7
