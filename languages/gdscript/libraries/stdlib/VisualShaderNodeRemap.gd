## A visual shader node for remap function.
class VisualShaderNodeRemap extends VisualShaderNode:

  ## Select the scalar or vector type used for the remap operation.
  var op_type: int

  ## A floating-point scalar type.
  const OP_TYPE_SCALAR = 0

  ## A 2D vector type.
  const OP_TYPE_VECTOR_2D = 1

  ## The `value` port uses a 2D vector type, while the `input min`, `input max`, `output min`, and `output max` ports use a floating-point scalar type.
  const OP_TYPE_VECTOR_2D_SCALAR = 2

  ## A 3D vector type.
  const OP_TYPE_VECTOR_3D = 3

  ## The `value` port uses a 3D vector type, while the `input min`, `input max`, `output min`, and `output max` ports use a floating-point scalar type.
  const OP_TYPE_VECTOR_3D_SCALAR = 4

  ## A 4D vector type.
  const OP_TYPE_VECTOR_4D = 5

  ## The `value` port uses a 4D vector type, while the `input min`, `input max`, `output min`, and `output max` ports use a floating-point scalar type.
  const OP_TYPE_VECTOR_4D_SCALAR = 6

  ## Represents the size of the `OpType` enum.
  const OP_TYPE_MAX = 7
