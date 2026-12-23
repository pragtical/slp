## A `Transform3D` operator to be used within the visual shader graph.
class VisualShaderNodeTransformOp extends VisualShaderNode:

  ## The type of the operation to be performed on the transforms.
  var operator: int

  ## Multiplies transform `a` by the transform `b`.
  const OP_AxB = 0

  ## Multiplies transform `b` by the transform `a`.
  const OP_BxA = 1

  ## Performs a component-wise multiplication of transform `a` by the transform `b`.
  const OP_AxB_COMP = 2

  ## Performs a component-wise multiplication of transform `b` by the transform `a`.
  const OP_BxA_COMP = 3

  ## Adds two transforms.
  const OP_ADD = 4

  ## Subtracts the transform `a` from the transform `b`.
  const OP_A_MINUS_B = 5

  ## Subtracts the transform `b` from the transform `a`.
  const OP_B_MINUS_A = 6

  ## Divides the transform `a` by the transform `b`.
  const OP_A_DIV_B = 7

  ## Divides the transform `b` by the transform `a`.
  const OP_B_DIV_A = 8

  ## Represents the size of the `Operator` enum.
  const OP_MAX = 9
