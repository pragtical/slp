## A vector function to be used within the visual shader graph.
class VisualShaderNodeVectorFunc extends VisualShaderNodeVectorBase:

  ## The function to be performed.
  var function: int

  ## Normalizes the vector so that it has a length of `1` but points in the same direction.
  const FUNC_NORMALIZE = 0

  ## Clamps the value between `0.0` and `1.0`.
  const FUNC_SATURATE = 1

  ## Returns the opposite value of the parameter.
  const FUNC_NEGATE = 2

  ## Returns `1/vector`.
  const FUNC_RECIPROCAL = 3

  ## Returns the absolute value of the parameter.
  const FUNC_ABS = 4

  ## Returns the arc-cosine of the parameter.
  const FUNC_ACOS = 5

  ## Returns the inverse hyperbolic cosine of the parameter.
  const FUNC_ACOSH = 6

  ## Returns the arc-sine of the parameter.
  const FUNC_ASIN = 7

  ## Returns the inverse hyperbolic sine of the parameter.
  const FUNC_ASINH = 8

  ## Returns the arc-tangent of the parameter.
  const FUNC_ATAN = 9

  ## Returns the inverse hyperbolic tangent of the parameter.
  const FUNC_ATANH = 10

  ## Finds the nearest integer that is greater than or equal to the parameter.
  const FUNC_CEIL = 11

  ## Returns the cosine of the parameter.
  const FUNC_COS = 12

  ## Returns the hyperbolic cosine of the parameter.
  const FUNC_COSH = 13

  ## Converts a quantity in radians to degrees.
  const FUNC_DEGREES = 14

  ## Base-e Exponential.
  const FUNC_EXP = 15

  ## Base-2 Exponential.
  const FUNC_EXP2 = 16

  ## Finds the nearest integer less than or equal to the parameter.
  const FUNC_FLOOR = 17

  ## Computes the fractional part of the argument.
  const FUNC_FRACT = 18

  ## Returns the inverse of the square root of the parameter.
  const FUNC_INVERSE_SQRT = 19

  ## Natural logarithm.
  const FUNC_LOG = 20

  ## Base-2 logarithm.
  const FUNC_LOG2 = 21

  ## Converts a quantity in degrees to radians.
  const FUNC_RADIANS = 22

  ## Finds the nearest integer to the parameter.
  const FUNC_ROUND = 23

  ## Finds the nearest even integer to the parameter.
  const FUNC_ROUNDEVEN = 24

  ## Extracts the sign of the parameter, i.e. returns `-1` if the parameter is negative, `1` if it's positive and `0` otherwise.
  const FUNC_SIGN = 25

  ## Returns the sine of the parameter.
  const FUNC_SIN = 26

  ## Returns the hyperbolic sine of the parameter.
  const FUNC_SINH = 27

  ## Returns the square root of the parameter.
  const FUNC_SQRT = 28

  ## Returns the tangent of the parameter.
  const FUNC_TAN = 29

  ## Returns the hyperbolic tangent of the parameter.
  const FUNC_TANH = 30

  ## Returns a value equal to the nearest integer to the parameter whose absolute value is not larger than the absolute value of the parameter.
  const FUNC_TRUNC = 31

  ## Returns `1.0 - vector`.
  const FUNC_ONEMINUS = 32

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 33
