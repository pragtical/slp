-doc """
Erlang/OTP stdlib module. Call its exports as `math:Function(Args)`.
""".
-module(math).

  -doc """
  Returns the arc cosine of X in radians.
  Types: `X :: number()`.
  """.
  -spec acos(X) -> float().

  -doc """
  Returns the inverse hyperbolic cosine of X.
  Types: `X :: number()`.
  """.
  -spec acosh(X) -> float().

  -doc """
  Returns the arc sine of X in radians.
  Types: `X :: number()`.
  """.
  -spec asin(X) -> float().

  -doc """
  Returns the inverse hyperbolic sine of X.
  Types: `X :: number()`.
  """.
  -spec asinh(X) -> float().

  -doc """
  Returns the arc tangent of X in radians.
  Types: `X :: number()`.
  """.
  -spec atan(X) -> float().

  -doc """
  Returns the arc tangent of Y/X in radians, using the signs of both arguments to determine the quadrant of the return value.
  Types: `Y :: number(), X :: number()`.
  """.
  -spec atan2(Y, X) -> float().

  -doc """
  Returns the inverse hyperbolic tangent of X.
  Types: `X :: number()`.
  """.
  -spec atanh(X) -> float().

  -doc """
  Returns the ceiling of X.
  Types: `X :: number()`.
  """.
  -spec ceil(X) -> float().

  -doc """
  Returns the cosine of X in radians.
  Types: `X :: number()`.
  """.
  -spec cos(X) -> float().

  -doc """
  Returns the hyperbolic cosine of X.
  Types: `X :: number()`.
  """.
  -spec cosh(X) -> float().

  -doc """
  Returns the error function of X.
  Types: `X :: number()`.
  """.
  -spec erf(X) -> float().

  -doc """
  Returns 1.0 - erf(X), computed using methods that avoid cancellation for large X.
  Types: `X :: number()`.
  """.
  -spec erfc(X) -> float().

  -doc """
  Returns e raised to the power of X.
  Types: `X :: number()`.
  """.
  -spec exp(X) -> float().

  -doc """
  Returns the floor of X.
  Types: `X :: number()`.
  """.
  -spec floor(X) -> float().

  -doc """
  Returns the floating point remainder X divided by Y.
  Types: `X :: number(), Y :: number()`.
  """.
  -spec fmod(X, Y) -> float().

  -doc """
  Returns the natural logarithm of X.
  Types: `X :: number()`.
  """.
  -spec log(X) -> float().

  -doc """
  Returns logarithm of X to base 10.
  Types: `X :: number()`.
  """.
  -spec log10(X) -> float().

  -doc """
  Returns logarithm of X to base 2.
  Types: `X :: number()`.
  """.
  -spec log2(X) -> float().

  -doc """
  Returns the ratio of the circumference of a circle to its diameter.
  """.
  -spec pi() -> float().

  -doc """
  Raise X to the power N.
  Types: `X :: number(), N :: number()`.
  """.
  -spec pow(X, N) -> float().

  -doc """
  Returns the sine of X in radians.
  Types: `X :: number()`.
  """.
  -spec sin(X) -> float().

  -doc """
  Returns the hyperbolic sine of X.
  Types: `X :: number()`.
  """.
  -spec sinh(X) -> float().

  -doc """
  Returns the non-negative square root of X.
  Types: `X :: number()`.
  """.
  -spec sqrt(X) -> float().

  -doc """
  Returns the tangent of X in radians.
  Types: `X :: number()`.
  """.
  -spec tan(X) -> float().

  -doc """
  Returns the hyperbolic tangent of X.
  Types: `X :: number()`.
  """.
  -spec tanh(X) -> float().

  -doc """
  Returns the ratio of the circumference of a circle to its radius.
  """.
  -spec tau() -> float().
