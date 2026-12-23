## A scalar integer function to be used within the visual shader graph.
class VisualShaderNodeIntFunc extends VisualShaderNode:

  ## A function to be applied to the scalar.
  var function: int

  ## Returns the absolute value of the parameter. Translates to `abs(x)` in the Godot Shader Language.
  const FUNC_ABS = 0

  ## Negates the `x` using `-(x)`.
  const FUNC_NEGATE = 1

  ## Extracts the sign of the parameter. Translates to `sign(x)` in the Godot Shader Language.
  const FUNC_SIGN = 2

  ## Returns the result of bitwise `NOT` operation on the integer. Translates to `~a` in the Godot Shader Language.
  const FUNC_BITWISE_NOT = 3

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 4
