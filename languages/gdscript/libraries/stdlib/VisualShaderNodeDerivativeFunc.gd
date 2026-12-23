## Calculates a derivative within the visual shader graph.
class VisualShaderNodeDerivativeFunc extends VisualShaderNode:

  ## A derivative function type.
  var function: int

  ## A type of operands and returned value.
  var op_type: int

  ## Sets the level of precision to use for the derivative function. When using the Compatibility renderer, this setting has no effect.
  var precision: int

  ## A floating-point scalar.
  const OP_TYPE_SCALAR = 0

  ## A 2D vector type.
  const OP_TYPE_VECTOR_2D = 1

  ## A 3D vector type.
  const OP_TYPE_VECTOR_3D = 2

  ## A 4D vector type.
  const OP_TYPE_VECTOR_4D = 3

  ## Represents the size of the `OpType` enum.
  const OP_TYPE_MAX = 4

  ## Sum of absolute derivative in `x` and `y`.
  const FUNC_SUM = 0

  ## Derivative in `x` using local differencing.
  const FUNC_X = 1

  ## Derivative in `y` using local differencing.
  const FUNC_Y = 2

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 3

  ## No precision is specified, the GPU driver is allowed to use whatever level of precision it chooses. This is the default option and is equivalent to using `dFdx()` or `dFdy()` in text shaders.
  const PRECISION_NONE = 0

  ## The derivative will be calculated using the current fragment's neighbors (which may not include the current fragment). This tends to be faster than using `PRECISION_FINE`, but may not be suitable when more precision is needed. This is equivalent to using `dFdxCoarse()` or `dFdyCoarse()` in text shaders.
  const PRECISION_COARSE = 1

  ## The derivative will be calculated using the current fragment and its immediate neighbors. This tends to be slower than using `PRECISION_COARSE`, but may be necessary when more precision is needed. This is equivalent to using `dFdxFine()` or `dFdyFine()` in text shaders.
  const PRECISION_FINE = 2

  ## Represents the size of the `Precision` enum.
  const PRECISION_MAX = 3
