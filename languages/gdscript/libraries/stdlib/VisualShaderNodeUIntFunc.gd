## An unsigned scalar integer function to be used within the visual shader graph.
class VisualShaderNodeUIntFunc extends VisualShaderNode:

  ## A function to be applied to the scalar.
  var function: int

  ## Negates the `x` using `-(x)`.
  const FUNC_NEGATE = 0

  ## Returns the result of bitwise `NOT` operation on the integer. Translates to `~a` in the Godot Shader Language.
  const FUNC_BITWISE_NOT = 1

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 2
