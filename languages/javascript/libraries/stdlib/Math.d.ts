/**
 * Math for ``. Check availability before using it in the current execution context.
 */
declare const Math: {

  /**
   * Returns the number of leading zero bits in the 32-bit binary representation of a number.
   */
  clz32(x: number): number;

  /**
   * Returns the result of 32-bit multiplication of two numbers.
   */
  imul(x: number, y: number): number;

  /**
   * Returns the sign of the x, indicating whether x is positive, negative or zero.
   */
  sign(x: number): number;

  /**
   * Returns the base 10 logarithm of a number.
   */
  log10(x: number): number;

  /**
   * Returns the base 2 logarithm of a number.
   */
  log2(x: number): number;

  /**
   * Returns the natural logarithm of 1 + x.
   */
  log1p(x: number): number;

  /**
   * Returns the result of (e^x - 1), which is an implementation-dependent approximation to subtracting 1 from the exponential function of x (e raised to the power of x, where e is the base of the natural logarithms).
   */
  expm1(x: number): number;

  /**
   * Returns the hyperbolic cosine of a number.
   */
  cosh(x: number): number;

  /**
   * Returns the hyperbolic sine of a number.
   */
  sinh(x: number): number;

  /**
   * Returns the hyperbolic tangent of a number.
   */
  tanh(x: number): number;

  /**
   * Returns the inverse hyperbolic cosine of a number.
   */
  acosh(x: number): number;

  /**
   * Returns the inverse hyperbolic sine of a number.
   */
  asinh(x: number): number;

  /**
   * Returns the inverse hyperbolic tangent of a number.
   */
  atanh(x: number): number;

  /**
   * Returns the square root of the sum of squares of its arguments.
   */
  hypot(...values: number[]): number;

  /**
   * Returns the integral part of the numeric expression x, removing any fractional digits. If x is already an integer, the result is x.
   */
  trunc(x: number): number;

  /**
   * Returns the nearest single precision float representation of a number.
   */
  fround(x: number): number;

  /**
   * Returns an implementation-dependent approximation to the cube root of number.
   */
  cbrt(x: number): number;

  /**
   * Returns the nearest half precision float representation of a number.
   */
  f16round(x: number): number;

  /**
   * The mathematical constant e. This is Euler's number, the base of natural logarithms.
   */
  E: number;

  /**
   * The natural logarithm of 10.
   */
  LN10: number;

  /**
   * The natural logarithm of 2.
   */
  LN2: number;

  /**
   * The base-2 logarithm of e.
   */
  LOG2E: number;

  /**
   * The base-10 logarithm of e.
   */
  LOG10E: number;

  /**
   * Pi. This is the ratio of the circumference of a circle to its diameter.
   */
  PI: number;

  /**
   * The square root of 0.5, or, equivalently, one divided by the square root of 2.
   */
  SQRT1_2: number;

  /**
   * The square root of 2.
   */
  SQRT2: number;

  /**
   * Returns the absolute value of a number (the value without regard to whether it is positive or negative). For example, the absolute value of -5 is the same as the absolute value of 5.
   */
  abs(x: number): number;

  /**
   * Returns the arc cosine (or inverse cosine) of a number.
   */
  acos(x: number): number;

  /**
   * Returns the arcsine of a number.
   */
  asin(x: number): number;

  /**
   * Returns the arctangent of a number.
   */
  atan(x: number): number;

  /**
   * Returns the angle (in radians) between the X axis and the line going through both the origin and the given point.
   */
  atan2(y: number, x: number): number;

  /**
   * Returns the smallest integer greater than or equal to its numeric argument.
   */
  ceil(x: number): number;

  /**
   * Returns the cosine of a number.
   */
  cos(x: number): number;

  /**
   * Returns e (the base of natural logarithms) raised to a power.
   */
  exp(x: number): number;

  /**
   * Returns the greatest integer less than or equal to its numeric argument.
   */
  floor(x: number): number;

  /**
   * Returns the natural logarithm (base e) of a number.
   */
  log(x: number): number;

  /**
   * Returns the larger of a set of supplied numeric expressions.
   */
  max(...values: number[]): number;

  /**
   * Returns the smaller of a set of supplied numeric expressions.
   */
  min(...values: number[]): number;

  /**
   * Returns the value of a base expression taken to a specified power.
   */
  pow(x: number, y: number): number;

  /**
   * Returns a pseudorandom number between 0 and 1.
   */
  random(): number;

  /**
   * Returns a supplied numeric expression rounded to the nearest integer.
   */
  round(x: number): number;

  /**
   * Returns the sine of a number.
   */
  sin(x: number): number;

  /**
   * Returns the square root of a number.
   */
  sqrt(x: number): number;

  /**
   * Returns the tangent of a number.
   */
  tan(x: number): number;
};
