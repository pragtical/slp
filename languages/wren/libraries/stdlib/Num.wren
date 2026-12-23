// Double-precision number. Use Num.fromString(text) to parse input and handle null if conversion fails.
class Num {
  // Attempts to parse `value` as a decimal literal and return it as an instance of `Num`. If the number cannot be parsed `null` will be returned.
  static fromString(value) {}

  // The value of &infin;.
  static infinity {}

  // One value representing a NaN.
  static nan {}

  // The value of &pi;.
  static pi {}

  // The value of &tau;. This is equivalent to ```2 * Num.pi```.
  static tau {}

  // The largest representable numeric value.
  static largest {}

  // The smallest positive representable numeric value.
  static smallest {}

  // The largest integer that Wren can safely represent. It's a constant value of `9007199254740991`.
  static maxSafeInteger {}

  // The smallest integer Wren can safely represent. It's a constant value of `-9007199254740991`.
  static minSafeInteger {}

  // The absolute value of the number.
  abs {}

  // The arc cosine of the number.
  acos {}

  // The arc sine of the number.
  asin {}

  // The arc tangent of the number.
  atan {}

  // The arc tangent of the number when divided by `x`, using the signs of the two numbers to determine the quadrant of the result.
  atan(x) {}

  // The cube root of the number.
  cbrt {}

  // Rounds the number up to the nearest integer.
  ceil {}

  // The cosine of the number.
  cos {}

  // Rounds the number down to the nearest integer.
  floor {}

  // The fractional part of a number i.e. the part after any decimal point.
  fraction {}

  // Whether the number is positive or negative infinity or not.
  isInfinity {}

  // Whether the number is an integer or has some fractional component.
  isInteger {}

  // Whether the number is not a number. This is `false` for normal number values and infinities, and `true` for the result of `0/0`, the square root of a negative number, etc.
  isNan {}

  // The natural logarithm of the number. Returns `nan` if the base is negative.
  log {}

  // The binary (base-2) logarithm of the number. Returns `nan` if the base is negative.
  log2 {}

  // The exponential `e` (Euler’s number) raised to the number. This: `eⁿ`.
  exp {}

  // Returns the minimum value when comparing this number and `other`.
  min(other) {}

  // Returns the maximum value when comparing this number and `other`.
  max(other) {}

  // Clamps a number into the range of `min` and `max`. If this number is less than min, `min` is returned. If bigger than `max`, `max` is returned. Otherwise, the number itself is returned.
  clamp(min, max) {}

  // Raises this number (the base) to `power`. Returns `nan` if the base is negative.
  pow(power) {}

  // Rounds the number to the nearest integer.
  round {}

  // The sign of the number, expressed as a -1, 1 or 0, for negative and positive numbers, and zero.
  sign {}

  // The sine of the number.
  sin {}

  // The square root of the number. Returns `nan` if the number is negative.
  sqrt {}

  // The tangent of the number.
  tan {}

  // The string representation of the number.
  toString {}

  // Rounds the number to the nearest integer towards zero.
  truncate {}
}
