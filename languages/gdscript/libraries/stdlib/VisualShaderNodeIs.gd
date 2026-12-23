## A boolean comparison operator to be used within the visual shader graph.
class VisualShaderNodeIs extends VisualShaderNode:

  ## The comparison function.
  var function: int

  ## Comparison with `INF` (Infinity).
  const FUNC_IS_INF = 0

  ## Comparison with `NaN` (Not a Number; indicates invalid numeric results, such as division by zero).
  const FUNC_IS_NAN = 1

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 2
