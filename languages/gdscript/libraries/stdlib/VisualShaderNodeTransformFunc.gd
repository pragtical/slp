## Computes a `Transform3D` function within the visual shader graph.
class VisualShaderNodeTransformFunc extends VisualShaderNode:

  ## The function to be computed.
  var function: int

  ## Perform the inverse operation on the `Transform3D` matrix.
  const FUNC_INVERSE = 0

  ## Perform the transpose operation on the `Transform3D` matrix.
  const FUNC_TRANSPOSE = 1

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 2
