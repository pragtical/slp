/** Use `Math` from the ReScript standard library. */
module Math: {

  /** `abs(v)` returns absolute value of `v`. See [`Math.abs`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/abs) on MDN. */
  let abs: (int) => int

  /** `clz32(v)` returns the number of leading zero bits of the argument's 32 bit int representation. See [`Math.clz32`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/clz32) on MDN. */
  let clz32: (int) => int

  /** `imul(a, b)` returns 32-bit integer multiplication. Use this only when you need to optimize performance of multiplication of numbers stored as 32-bit integers. See [`Math.imul`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/imul) on MDN. */
  let imul: (int, int) => int

  /** `min(a, b)` returns the minimum of its two integer arguments. See [`Math.min`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/min) on MDN. */
  let min: (int, int) => int

  /** `minMany(arr)` returns the minimum of the integers in the given array `arr`. Returns `Infinity` if `arr` is empty. See [`Math.min`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/min) on MDN. */
  let minMany: (array<int>) => int

  /** `max(a, b)` returns the maximum of its two integer arguments. See [`Math.max`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/max) on MDN. */
  let max: (int, int) => int

  /** `maxMany(arr)` returns the maximum of the integers in the given array `arr`. Returns `Infinity` if `arr` is empty. See [`Math.max`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/max) on MDN. */
  let maxMany: (array<int>) => int

  /** `pow(a, ~exp)` throws the given base `a` to the given exponent `exp`. See [`Math.pow`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/pow) on MDN. */
  let pow: (int, ~exp: int) => int

  /** `sign(v)` returns the sign of its integer argument: `-1` if negative, `0` if zero, `1` if positive. See [`Math.sign`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/sign) on MDN. */
  let sign: (int) => int

  /** floor(v) returns the largest `int` less than or equal to the argument; See [`Math.floor`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/floor) on MDN. */
  let floor: (float) => int

  /** ceil(v) returns the smallest `int` greater than or equal to the argument; See [`Math.floor`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/floor) on MDN. */
  let ceil: (float) => int

  /** `random(minVal, maxVal)` returns a random integer number in the half-closed interval \[minVal, maxVal). See [`Math.random`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/random) on MDN. */
  let random: (int, int) => int

  /** `abs(v)` returns absolute value of `v`. See [`Math.abs`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/abs) on MDN. */
  let abs: (float) => float

  /** `acos(v)` returns arccosine (in radians) of argument `v`, returns `NaN` if the argument is outside the range \[-1.0, 1.0\]. See [`Math.acos`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/acos) on MDN. */
  let acos: (float) => float

  /** `acosh(v)` returns the inverse hyperbolic arccosine (in radians) of argument `v`, returns `NaN` if the argument is less than `1.0`. See [`Math.acosh`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/acosh) on MDN. */
  let acosh: (float) => float

  /** `asin(v)` returns the inverse sine (in radians) of argument `v`, returns `NaN` if the argument `v` is outside the range \[-1.0, 1.0\]. See [`Math.asin`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/asin) on MDN. */
  let asin: (float) => float

  /** `asinh(v)` returns the inverse hyperbolic sine of argument `v`. See [`Math.asinh`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/asinh) on MDN. */
  let asinh: (float) => float

  /** `atan(v)` returns the inverse tangent (in radians) of argument `v`. See [`Math.atan`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/atan) on MDN. */
  let atan: (float) => float

  /** `atanh(v)` returns the invert hyperbolic tangent of argument `v`. Returns `NaN` if the argument `v` is is outside the range \[-1.0, 1.0\] and `Infinity` if `v` is `-1.0` or `1.0`. See [`Math.atanh`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/atanh) on MDN. */
  let atanh: (float) => float

  /** `atan2(~y, ~x)` returns the angle (in radians) of the quotient `y /. x`. It is also the angle between the *x*\-axis and point (*x*, *y*). See [`Math.atan2`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/atan2) on MDN. */
  let atan2: (~y: float, ~x: float) => float

  /** `cbrt(v)` returns the cube root of argument `v`. See [`Math.cbrt`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/cbrt) on MDN. */
  let cbrt: (float) => float

  /** `ceil(v)` returns the smallest integral value greater than or equal to the argument `v`. The result is a `float` and is not restricted to the `int` data type range. See [`Math.ceil`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/ceil) on MDN. */
  let ceil: (float) => float

  /** `cos(v)` returns the cosine of argument `v`, which must be specified in radians. See [`Math.cos`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/cos) on MDN. */
  let cos: (float) => float

  /** `cosh(v)` returns the hyperbolic cosine of argument `v`, which must be specified in radians. See [`Math.cosh`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/cosh) on MDN. */
  let cosh: (float) => float

  /** `exp(v)` returns natural exponentional, returns *e* (the base of natural logarithms) to the power of the given argument `v`. See [`Math.exp`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/exp) on MDN. */
  let exp: (float) => float

  /** `expm1(v)` returns *e* (the base of natural logarithms) to the power of the given argument `v` minus 1. See [`Math.expm1`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/expm1) on MDN. */
  let expm1: (float) => float

  /** `floor(v)` returns the largest integral value less than or equal to the argument `v`. The result is a `float` and is not restricted to the `int` data type range. See [`Math.floor`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/floor) on MDN. */
  let floor: (float) => float

  /** `fround(v)` returns the nearest single precision float. See [`Math.fround`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/fround) on MDN. */
  let fround: (float) => float

  /** `hypot(a, b)` returns the square root of the sum of squares of its two arguments (the Pythagorean formula). See [`Math.hypot`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/hypot) on MDN. */
  let hypot: (float, float) => float

  /** `hypotMany(arr)` returns the square root of the sum of squares of the numbers in the array argument (generalized Pythagorean equation). Using an array allows you to have more than two items. If `arr` is an empty array then returns `0.0`. See [`Math.hypot`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/hypot) on MDN. */
  let hypotMany: (array<float>) => float

  /** `log(v)` returns the natural logarithm of argument `v`, this is the number *x* such that `e^x` equals the argument. Returns `NaN` for negative arguments and `Infinity` for `0.0` or `-0.0`. See [`Math.log`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/log) on MDN. */
  let log: (float) => float

  /** `log1p(v)` returns the natural logarithm of one plus the argument `v`. Returns `NaN` for arguments less than `-1` and `Infinity` if `v` is `-1.0`. See [`Math.log1p`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/log1p) on MDN. */
  let log1p: (float) => float

  /** `log10(v)` returns the base 10 logarithm of argument `v`. Returns `NaN` for negative `v`. If `v` is `-0.0` or `0.0` returns `Infinity`. See [`Math.log10`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/log10) on MDN. */
  let log10: (float) => float

  /** `log2(v)` returns the base 2 logarithm of argument `v`. Returns `NaN` for negative `v` and `Infinity` if `v` is `-0.0` or `0.0`. See [`Math.log2`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/log2) on MDN. */
  let log2: (float) => float

  /** `min(a, b)` returns the minimum of its two float arguments. See [`Math.min`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/min) on MDN. */
  let min: (float, float) => float

  /** `minMany(arr)` returns the minimum of the float in the given array `arr`. Returns `Infinity` if `arr` is empty. See [`Math.min`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/min) on MDN. */
  let minMany: (array<float>) => float

  /** `max(a, b)` returns the maximum of its two float arguments. See [`Math.max`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/max) on MDN. */
  let max: (float, float) => float

  /** `maxMany(arr)` returns the maximum of the float in the given array `arr`. Returns `Infinity` if `arr` is empty. See [`Math.max`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/max) on MDN. */
  let maxMany: (array<float>) => float

  /** `pow(a, ~exp)` throws the given base `a` to the given exponent `exp`. See [`Math.pow`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/pow) on MDN. */
  let pow: (float, ~exp: float) => float

  /** `random()` returns a random number in the half-closed interval \[0,1\]. See [`Math.random`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/random) on MDN. */
  let random: (unit) => float

  /** `round(v)` returns then value of `v` rounded to nearest integral value (expressed as a float). If the fractional portion of the argument `v` is greater than `0.5`, the argument `v` is rounded to the float with the next higher absolute value. See [`Math.round`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/round) on MDN. */
  let round: (float) => float

  /** `sign(v)` returns the sign of its foat argument: `-1` if negative, `0` if zero, `1` if positive. See [`Math.sign`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/sign) on MDN. */
  let sign: (float) => float

  /** `sin(v)` returns the sine of argument `v`, which must be specified in radians. See [`Math.sin`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/sin) on MDN. */
  let sin: (float) => float

  /** `sinh(v)` returns then hyperbolic sine of argument `v`, which must be specified in radians. See [`Math.sinh`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/sinh) on MDN. */
  let sinh: (float) => float

  /** `sqrt(v)` returns the square root of `v`. If `v` is negative returns `NaN`. See [`Math.sqrt`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/sqrt) on MDN. */
  let sqrt: (float) => float

  /** `tan(v)` returns the tangent of argument `v`, which must be specified in radians. Returns `NaN` if `v` is positive `Infinity` or negative `Infinity`. See [`Math.tan`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/tan) on MDN. */
  let tan: (float) => float

  /** `tanh(v)` returns the hyperbolic tangent of argument `v`, which must be specified in radians. See [`Math.tanh`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/tanh) on MDN. */
  let tanh: (float) => float

  /** `trunc(v)` truncates the argument `v`, i.e., removes fractional digits. See [`Math.trunc`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math/trunc) on MDN. */
  let trunc: (float) => float

}
