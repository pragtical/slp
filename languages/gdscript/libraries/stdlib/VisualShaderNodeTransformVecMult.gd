## Multiplies a `Transform3D` and a `Vector3` within the visual shader graph.
class VisualShaderNodeTransformVecMult extends VisualShaderNode:

  ## The multiplication type to be performed.
  var operator: int

  ## Multiplies transform `a` by the vector `b`.
  const OP_AxB = 0

  ## Multiplies vector `b` by the transform `a`.
  const OP_BxA = 1

  ## Multiplies transform `a` by the vector `b`, skipping the last row and column of the transform.
  const OP_3x3_AxB = 2

  ## Multiplies vector `b` by the transform `a`, skipping the last row and column of the transform.
  const OP_3x3_BxA = 3

  ## Represents the size of the `Operator` enum.
  const OP_MAX = 4
