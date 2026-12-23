import std/math

## Mathematical operations and constants. Trigonometric functions take angles in radians.
module math

  ## Computes the [binomial coefficient](https://en.wikipedia.org/wiki/Binomial_coefficient).
  func binom*(n, k: int): int

  ## Computes the [factorial](https://en.wikipedia.org/wiki/Factorial) of a non-negative integer `n`.
  func fac*(n: int): int

  ## Returns whether `x` is a `NaN`, more efficiently than via `classify(x) == fcNan`. Works even with `--passc:-ffast-math`.
  func isNaN*(x: SomeFloat): bool

  ## Returns true if `x` is negative, false otherwise.
  proc signbit*(x: SomeFloat): bool

  ## Returns a value with the magnitude of `x` and the sign of `y`; this works even if x or y are NaN, infinity or zero, all of which can carry a sign.
  func copySign*(x, y: T): T

  ## Classifies a floating point value.
  func classify*(x: float): FloatClass
  ## Checks if two float values are almost equal, using the [machine epsilon](https://en.wikipedia.org/wiki/Machine_epsilon).
  func almostEqual*(x, y: T; unitsInLastPlace: Natural = 4): bool

  ## Returns `true`, if `x` is a power of two, `false` otherwise.
  func isPowerOfTwo*(x: int): bool

  ## Returns `x` rounded up to the nearest power of two.
  func nextPowerOfTwo*(x: int): int

  ## Computes the logarithm of `x` to base `base`.
  func log*(x, base: T): T

  ## Computes the cotangent of `x` (`1/tan(x)`).
  func cot*(x: T): T

  ## Computes the secant of `x` (`1/cos(x)`).
  func sec*(x: T): T

  ## Computes the cosecant of `x` (`1/sin(x)`).
  func csc*(x: T): T

  ## Computes the hyperbolic cotangent of `x` (`1/tanh(x)`).
  func coth*(x: T): T

  ## Computes the hyperbolic secant of `x` (`1/cosh(x)`).
  func sech*(x: T): T

  ## Computes the hyperbolic cosecant of `x` (`1/sinh(x)`).
  func csch*(x: T): T

  ## Computes the inverse cotangent of `x` (`arctan(1/x)`).
  func arccot*(x: T): T

  ## Computes the inverse secant of `x` (`arccos(1/x)`).
  func arcsec*(x: T): T

  ## Computes the inverse cosecant of `x` (`arcsin(1/x)`).
  func arccsc*(x: T): T

  ## Computes the inverse hyperbolic cotangent of `x` (`arctanh(1/x)`).
  func arccoth*(x: T): T

  ## Computes the inverse hyperbolic secant of `x` (`arccosh(1/x)`).
  func arcsech*(x: T): T

  ## Computes the inverse hyperbolic cosecant of `x` (`arcsinh(1/x)`).
  func arccsch*(x: T): T

  ## Decimal rounding on a binary floating point number.
  func round*(x: T, places: int): T

  ## Floor division is conceptually defined as `floor(x / y)`.
  func floorDiv*(x, y: T): T

  ## Floor modulo is conceptually defined as `x - (floorDiv(x, y) * y)`.
  func floorMod*(x, y: T): T

  ## Returns euclidean division of `x` by `y`.
  func euclDiv*(x, y: T): T

  ## Returns euclidean modulo of `x` by `y`. `euclMod(x, y)` is non-negative.
  func euclMod*(x, y: T): T

  ## Ceil division is conceptually defined as `ceil(x / y)`.
  func ceilDiv*(x, y: T): T

  ## Splits `x` into a normalized fraction `frac` and an integral power of 2 `exp`, such that `abs(frac) in 0.5..<1` and `x == frac * 2 ^ exp`, except for special cases shown below.
  func frexp*(x: T): tuple[frac: T, exp: int]

  ## Overload of `frexp` that calls `(result, exponent) = frexp(x)`.
  func frexp*(x: T, exponent: var int): T

  ## Breaks `x` into an integer and a fractional part.
  func splitDecimal*(x: T): tuple[intpart: T, floatpart: T]

  ## Converts from degrees to radians.
  func degToRad*(d: T): T

  ## Converts from radians to degrees.
  func radToDeg*(d: T): T

  ## Sign function.
  func sgn*(x: T): int

  ## Computes the sum of the elements in `x`.
  func sum*(x: openArray[T]): T

  ## Computes the product of the elements in `x`.
  func prod*(x: openArray[T]): T

  ## Transforms ``x`` in-place (must be declared as `var`) into its product.
  func cumprod*(x: var openArray[T])

  ## Return cumulative (aka prefix) product of ``x``.
  func cumproded*(x: openArray[T]): seq[T]

  ## Returns the cumulative (aka prefix) summation of `x`.
  func cumsummed*(x: openArray[T]): seq[T]

  ## Transforms `x` in-place (must be declared as `var`) into its cumulative (aka prefix) summation.
  func cumsum*(x: var openArray[T])

  ## Computes the greatest common (positive) divisor of `x` and `y`.
  func gcd*(x, y: T): T

  ## Computes the greatest common (positive) divisor of the elements of `x`.
  func gcd*(x: openArray[T]): T

  ## Computes the least common multiple of `x` and `y`.
  func lcm*(x, y: T): T

  ## Like `system.clamp`, but takes a slice, so you can easily clamp within a range.
  func clamp*(val: T, bounds: Slice[T]): T

  ## Computes the least common multiple of the elements of `x`.
  func lcm*(x: openArray[T]): T
