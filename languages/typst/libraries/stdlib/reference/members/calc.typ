/// Typst operations available through `calc.`.
#let calc = (

  /// Calculates the absolute value of a numeric value.
  /// ```typst
  /// #calc.abs(-5) \
  /// #calc.abs(5pt - 2cm) \
  /// #calc.abs(2fr) \
  /// #calc.abs(decimal("-342.440"))
  /// ```
  #let abs(value) = value

  /// Raises a value to some exponent.
  /// ```typst
  /// #calc.pow(2, 3) \
  /// #calc.pow(decimal("2.5"), 2)
  /// ```
  #let pow(base, exponent) = decimal

  /// Raises a value to some exponent of $e$.
  /// ```typst
  /// #calc.exp(1)
  /// ```
  #let exp(exponent) = float

  /// Calculates the square root of a number.
  /// ```typst
  /// #calc.sqrt(16) \
  /// #calc.sqrt(2.5)
  /// ```
  #let sqrt(value) = float

  /// Calculates the real $n$#super[th] root of a number.
  /// ```typst
  /// #calc.root(16.0, 4) \
  /// #calc.root(27.0, 3)
  /// ```
  #let root(radicand, index) = float

  /// Calculates the sine of an angle.
  /// ```typst
  /// #calc.sin(1.5) \
  /// #calc.sin(90deg)
  /// ```
  #let sin(angle) = float

  /// Calculates the cosine of an angle.
  /// ```typst
  /// #calc.cos(1.5) \
  /// #calc.cos(90deg)
  /// ```
  #let cos(angle) = float

  /// Calculates the tangent of an angle.
  /// ```typst
  /// #calc.tan(1.5) \
  /// #calc.tan(90deg)
  /// ```
  #let tan(angle) = float

  /// Calculates the arcsine of a number.
  /// ```typst
  /// #calc.asin(0) \
  /// #calc.asin(1)
  /// ```
  #let asin(value) = angle

  /// Calculates the arccosine of a number.
  /// ```typst
  /// #calc.acos(0) \
  /// #calc.acos(1)
  /// ```
  #let acos(value) = angle

  /// Calculates the arctangent of a number.
  /// ```typst
  /// #calc.atan(0) \
  /// #calc.atan(1)
  /// ```
  #let atan(value) = angle

  /// Calculates the four-quadrant arctangent of a coordinate.
  /// ```typst
  /// #calc.atan2(1, 1) \
  /// #calc.atan2(-2, -3)
  /// ```
  #let atan2(x, y) = angle

  /// Calculates the hyperbolic sine of a hyperbolic angle.
  /// ```typst
  /// #calc.sinh(0) \
  /// #calc.sinh(1.5)
  /// ```
  #let sinh(value) = float

  /// Calculates the hyperbolic cosine of a hyperbolic angle.
  /// ```typst
  /// #calc.cosh(0) \
  /// #calc.cosh(1.5)
  /// ```
  #let cosh(value) = float

  /// Calculates the hyperbolic tangent of a hyperbolic angle.
  /// ```typst
  /// #calc.tanh(0) \
  /// #calc.tanh(1.5)
  /// ```
  #let tanh(value) = float

  /// Calculates the inverse hyperbolic sine of a number.
  /// ```typst
  /// #calc.asinh(0) \
  /// #calc.asinh(1)
  /// ```
  #let asinh(value) = float

  /// Calculates the inverse hyperbolic cosine of a number.
  /// ```typst
  /// #calc.acosh(1) \
  /// #calc.acosh(2.5)
  /// ```
  #let acosh(value) = float

  /// Calculates the inverse hyperbolic tangent of a number.
  /// ```typst
  /// #calc.atanh(0) \
  /// #calc.atanh(0.5)
  /// ```
  #let atanh(value) = float

  /// Calculates the logarithm of a number.
  /// ```typst
  /// #calc.log(100)
  /// ```
  #let log(value, base: base) = float

  /// Calculates the natural logarithm of a number.
  /// ```typst
  /// #calc.ln(calc.e)
  /// ```
  #let ln(value) = float

  /// Applies the error function to a number.
  /// ```typst
  /// #calc.erf(0.2)
  /// ```
  #let erf(value) = float

  /// Calculates the factorial of a number.
  /// ```typst
  /// #calc.fact(5)
  /// ```
  #let fact(number) = int

  /// Calculates a permutation.
  /// ```typst
  /// #calc.perm(5, 3)
  /// ```
  #let perm(base, numbers) = int

  /// Calculates a binomial coefficient.
  /// ```typst
  /// #calc.binom(10, 5)
  /// ```
  #let binom(n, k) = int

  /// Calculates the greatest common divisor of two integers.
  /// ```typst
  /// #calc.gcd(7, 42)
  /// ```
  #let gcd(a, b) = int

  /// Calculates the least common multiple of two integers.
  /// ```typst
  /// #calc.lcm(96, 13)
  /// ```
  #let lcm(a, b) = int

  /// Rounds a number down to the nearest integer.
  /// ```typst
  /// #calc.floor(500.1)
  /// #assert(calc.floor(3) == 3)
  /// #assert(calc.floor(3.14) == 3)
  /// #assert(calc.floor(decimal("-3.14")) == -4)
  /// ```
  #let floor(value) = int

  /// Rounds a number up to the nearest integer.
  /// ```typst
  /// #calc.ceil(500.1)
  /// #assert(calc.ceil(3) == 3)
  /// #assert(calc.ceil(3.14) == 4)
  /// #assert(calc.ceil(decimal("-3.14")) == -3)
  /// ```
  #let ceil(value) = int

  /// Returns the integer part of a number.
  /// ```typst
  /// #calc.trunc(15.9)
  /// #assert(calc.trunc(3) == 3)
  /// #assert(calc.trunc(-3.7) == -3)
  /// #assert(calc.trunc(decimal("8493.12949582390")) == 8493)
  /// ```
  #let trunc(value) = int

  /// Returns the fractional part of a number.
  /// ```typst
  /// #calc.fract(-3.1)
  /// #assert(calc.fract(3) == 0)
  /// #assert(calc.fract(decimal("234.23949211")) == decimal("0.23949211"))
  /// ```
  #let fract(value) = decimal

  /// Rounds a number to the nearest integer.
  #let round(value, digits: digits) = decimal

  /// Clamps a number between a minimum and maximum value.
  #let clamp(value, min, max) = decimal

  /// Determines the minimum of a sequence of values.
  /// ```typst
  /// #calc.min(1, -3, -5, 20, 3, 6) \
  /// #calc.min("typst", "is", "cool")
  /// ```
  #let min(..values) = value

  /// Determines the maximum of a sequence of values.
  /// ```typst
  /// #calc.max(1, -3, -5, 20, 3, 6) \
  /// #calc.max("typst", "is", "cool")
  /// ```
  #let max(..values) = value

  /// Determines whether an integer is even.
  /// ```typst
  /// #calc.even(4) \
  /// #calc.even(5) \
  /// #range(10).filter(calc.even)
  /// ```
  #let even(value) = bool

  /// Determines whether an integer is odd.
  /// ```typst
  /// #calc.odd(4) \
  /// #calc.odd(5) \
  /// #range(10).filter(calc.odd)
  /// ```
  #let odd(value) = bool

  /// Calculates the remainder of two numbers (signed modulo).
  /// ```typst
  /// #calc.rem(7, 3) \
  /// #calc.rem(7, -3) \
  /// #calc.rem(-7, 3) \
  /// #calc.rem(-7, -3) \
  /// #calc.rem(1.75, 0.5)
  /// ```
  #let rem(dividend, divisor) = decimal

  /// Performs euclidean division of two numbers.
  #let div-euclid(dividend, divisor) = decimal

  /// This calculates the least nonnegative remainder of a division (nonnegative modulo).
  #let rem-euclid(dividend, divisor) = decimal

  /// Calculates the quotient (floored division) of two numbers.
  /// ```typst
  /// $ "quo"(a, b) &= floor(a/b) \
  /// "quo"(14, 5) &= #calc.quo(14, 5) \
  /// "quo"(3.46, 0.5) &= #calc.quo(3.46, 0.5) $
  /// ```
  #let quo(dividend, divisor) = int

  /// Calculates the $p$-norm of a sequence of values.
  /// ```typst
  /// #calc.norm(1, 2, -3, 0.5) \
  /// #calc.norm(p: 3, 1, 2)
  /// ```
  #let norm(p: p, ..values) = float

)
