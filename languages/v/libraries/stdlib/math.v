// `math` provides commonly used mathematical functions for trigonometry, logarithms, etc.
module math

  // Euler's number, the base of the natural logarithm. Use `math.exp(x)` to compute its powers.
  // Use `math.e` for the declared value `2.71828182845904523536028747135266249775724709369995957496696763`.
  pub const e

  // The gap between one and the next larger representable `f64` value.
  // Use `math.epsilon` for the declared value `2.2204460492503130808472633361816E-16`.
  pub const epsilon

  // Natural logarithm of ten. Divide a natural logarithm by this value to convert it to base ten.
  // Use `math.ln10` for the declared value `2.30258509299404568401799145468436420760110148862877297603332790`.
  pub const ln10

  // Natural logarithm of two. Divide a natural logarithm by this value to convert it to base two.
  // Use `math.ln2` for the declared value `0.693147180559945309417232121458176568075500134360255254120680009`.
  pub const ln2
  // Log10 e in `math`, defined as `1.0`.
  pub const log10_e
  // Log2 e in `math`, defined as `1.0`.
  pub const log2_e

  // Floating-point limit values
  // max is the largest finite value representable by the type.
  // smallest_non_zero is the smallest positive, non-zero value representable by the type.
  // 2**127 * (2**24 - 1) / 2**23
  pub const max_f32

  // 2**1023 * (2**53 - 1) / 2**52
  pub const max_f64
  // One over pi in `math`, defined as `1.0`.
  pub const one_over_pi
  // One over tau in `math`, defined as `1.0`.
  pub const one_over_tau

  // Use `math.phi` for the declared value `1.61803398874989484820458683436563811772030917980576286213544862`.
  pub const phi

  // The ratio of a circle's circumference to its diameter. Multiply degrees by `math.pi / 180` to convert to radians.
  // Use `math.pi` for the declared value `3.14159265358979323846264338327950288419716939937510582097494459`.
  pub const pi

  // A quarter turn in radians, equal to half of `math.pi`.
  pub const pi_2

  // An angle of 45 degrees in radians.
  pub const pi_4

  // 1 / 2**(127 - 1 + 23)
  pub const smallest_non_zero_f32

  // Use `math.smallest_non_zero_f64` for the declared value `4.940656458412465441765687928682213723651e-324`.
  pub const smallest_non_zero_f64

  // Use `math.sqrt2` for the declared value `1.41421356237309504880168872420969807856967187537694807317667974`.
  pub const sqrt2

  // Use `math.sqrt_3` for the declared value `1.73205080756887729352744634150587236694280525381038062805580697`.
  pub const sqrt_3

  // Use `math.sqrt_5` for the declared value `2.23606797749978969640917366873127623544061835961152572427089724`.
  pub const sqrt_5

  // Use `math.sqrt_e` for the declared value `1.64872127070012814684865078781416357165377610071014801157507931`.
  pub const sqrt_e

  // Use `math.sqrt_phi` for the declared value `1.27201964951406896425242246173749149171560804184009624861664038`.
  pub const sqrt_phi

  // Use `math.sqrt_pi` for the declared value `1.77245385090551602729816748334114518279754945612238712821380779`.
  pub const sqrt_pi

  // Use `math.sqrt_tau` for the declared value `2.50662827463100050241576528481104525300698674060993831662992357`.
  pub const sqrt_tau

  // Use `math.tau` for the declared value `6.28318530717958647692528676655900576839433879875021164194988918`.
  pub const tau
  // Tau over2 in `math`, defined as `tau`.
  pub const tau_over2
  // Tau over4 in `math`, defined as `tau`.
  pub const tau_over4
  // Tau over8 in `math`, defined as `tau`.
  pub const tau_over8

  // Use `math.two_thirds` for the declared value `0.66666666666666666666666666666666666666666666666666666666666667`.
  pub const two_thirds

  // FloatClass classifies a floating-point value, as Go's math.Float64bits
  // inspection or Rust's classify do.
  pub enum FloatClass

  // neg returns the negation clamped to the type's range (negating min yields
  // max; negating an unsigned zero stays zero).
  pub fn (s Saturating) neg() Saturating[T]

  // str returns the decimal representation of the saturated value.
  pub fn (s Saturating) str() string

  // neg returns the wrapped negation.
  pub fn (s Wrapping) neg() Wrapping[T]

  // str returns the decimal representation of the wrapped value.
  pub fn (s Wrapping) str() string

  // abs returns the absolute value of `a`. Floating point zero always becomes positive zero.
  pub fn abs(a T) T

  // acos returns the arccosine, in radians, of x.
  //
  // special case is:
  // acos(x) = nan if x < -1 or x > 1
  pub fn acos(x f64) f64

  // acosh returns the non-negative area hyperbolic cosine of x
  pub fn acosh(x f64) f64

  // alike checks if a and b are equal
  pub fn alike(a f64, b f64) bool

  // angle_diff calculates the difference between angles in radians
  pub fn angle_diff(radian_a f64, radian_b f64) f64

  // aprox_cos returns an approximation of cos(a) made using lolremez
  pub fn aprox_cos(a f64) f64

  // aprox_sin returns an approximation of sin(a) made using lolremez
  pub fn aprox_sin(a f64) f64

  // asin returns the arcsine, in radians, of x.
  //
  // special cases are:
  // - `asin(±0) = ±0`
  // - `asin(x) = nan if x < -1 or x > 1`
  pub fn asin(x_ f64) f64

  // asinh returns the area hyperbolic sine of x
  pub fn asinh(x f64) f64

  // atan returns the arctangent, in radians, of x.
  //
  // special cases are:
  // - `atan(±0) = ±0`
  // - `atan(±inf) = ±pi/2.0`
  pub fn atan(x f64) f64

  // atan2 returns the arc tangent of y/x, using
  // the signs of the two to determine the quadrant
  // of the return value.
  //
  // special cases are (in order):
  // - `atan2(y, nan) = nan`
  // - `atan2(nan, x) = nan`
  // - `atan2(+0, x>=0) = +0`
  // - `atan2(-0, x>=0) = -0`
  // - `atan2(+0, x<=-0) = +pi`
  // - `atan2(-0, x<=-0) = -pi`
  // - `atan2(y>0, 0) = +pi/2.0`
  // - `atan2(y<0, 0) = -pi/2.0`
  // - `atan2(+inf, +inf) = +pi/4`
  // - `atan2(-inf, +inf) = -pi/4`
  // - `atan2(+inf, -inf) = 3pi/4`
  // - `atan2(-inf, -inf) = -3pi/4`
  // - `atan2(y, +inf) = 0`
  // - `atan2(y>0, -inf) = +pi`
  // - `atan2(y<0, -inf) = -pi`
  // - `atan2(+inf, x) = +pi/2.0`
  // - `atan2(-inf, x) = -pi/2.0`
  pub fn atan2(y f64, x f64) f64

  // atanh returns the area hyperbolic tangent of x
  pub fn atanh(x f64) f64

  // cbrt returns the cube root of a.
  //
  // special cases are:
  // - `cbrt(±0) = ±0`
  // - `cbrt(±inf) = ±inf`
  // - `cbrt(nan) = nan`
  pub fn cbrt(a f64) f64

  // ceil returns the least integer value greater than or equal to x.
  //
  // special cases are:
  // - `ceil(±0) = ±0`
  // - `ceil(±inf) = ±inf`
  // - `ceil(nan) = nan`
  pub fn ceil(x f64) f64

  // clamp returns x constrained between a and b
  pub fn clamp(x f64, a f64, b f64) f64

  // classify reports the class of x.
  pub fn classify(x f64) FloatClass

  // clip constrain the given value `x`, to lie between two further values `min_value` and `max_value`.
  // See: https://registry.khronos.org/OpenGL-Refpages/gl4/html/clamp.xhtml
  // Also: https://en.wikipedia.org/wiki/Clamp_(function)
  pub fn clip(x T, min_value T, max_value T) T

  // close checks if `actual` and `expected` are within 1e-14 of each other
  // Note: the `actual` and `expected` parameters are NOT symmetrical.
  // If you compare against a known expected number, put it in the *second* argument, especially if it is 0.
  pub fn close(actual f64, expected f64) bool

  // copysign returns a value with the magnitude of x and the sign of y
  pub fn copysign(x f64, y f64) f64

  // cos calculates cosine in radians (float64)
  pub fn cos(a f64) f64

  // cos calculates the cosine of the angle in radians
  pub fn cos(x f64) f64

  // cosf calculates cosine in radians (float32).
  pub fn cosf(a f32) f32

  // cosh returns the hyperbolic cosine of x in radians
  //
  // special cases are:
  // - `cosh(±0) = 1`
  // - `cosh(±inf) = +inf`
  // - `cosh(nan) = nan`
  pub fn cosh(x f64) f64

  // cot calculates cotangent of a number
  pub fn cot(a f64) f64

  // count_digits return the number of digits in the number passed.
  // Number argument accepts any integer type (i8|i16|int|int|i64) and will be cast to i64
  pub fn count_digits(number i64) int

  // cube returns the cube of the argument x, i.e. x * x * x
  pub fn cube(x T) T

  // cubic_bezier returns a linear interpolation between the control points,
  // specified by their X and Y coordinates in a single array of points `p`, and given the parameter t,
  // varying between 0.0 and 1.0 .
  // When `t` == 0.0, the output is P[0] .
  // When `t` == 1.0, the output is P[3] .
  // The points x[1],y[1] and x[2],y[2], serve as attractors.
  pub fn cubic_bezier(t f64, p []BezierPoint) BezierPoint

  // cubic_bezier_a returns a linear interpolation between the control points,
  // specified by their X and Y coordinates in 2 arrays, and given the parameter t,
  // varying between 0.0 and 1.0 .
  // When `t` == 0.0, the output is x[0],y[0] .
  // When `t` == 1.0, the output is x[3],y[3] .
  // The points x[1],y[1] and x[2],y[2], serve as attractors.
  pub fn cubic_bezier_a(t f64, x []f64, y []f64) BezierPoint

  // cubic_bezier_coords returns a linear interpolation between the control points,
  // specified by their X and Y coordinates, and given the parameter t,
  // varying between 0.0 and 1.0 .
  // When `t` == 0.0, the output is x0,y0 .
  // When `t` == 1.0, the output is x3,y3 .
  // The points x1,y1 and x2,y2, serve as attractors.
  pub fn cubic_bezier_coords(t f64, x0 f64, x1 f64, x2 f64, x3 f64, y0 f64, y1 f64, y2 f64, y3 f64) BezierPoint

  // cubic_bezier_fa returns a linear interpolation between the control points,
  // specified by their X and Y coordinates in 2 fixed arrays, and given the parameter t,
  // varying between 0.0 and 1.0 .
  // When `t` == 0.0, the output is x[0],y[0] .
  // When `t` == 1.0, the output is x[3],y[3] .
  // The points x[1],y[1] and x[2],y[2], serve as attractors.
  pub fn cubic_bezier_fa(t f64, x [4]f64, y [4]f64) BezierPoint

  // degrees converts an angle in radians to a corresponding angle in degrees.
  pub fn degrees(radians f64) f64

  // digits returns an array of the digits of `num` in the given optional `base`.
  // The `num` argument accepts any integer type (i8|i16|int|int|i64), and will be cast to i64
  // The `base:` argument is optional, it will default to base: 10.
  // This function returns an array of the digits in reverse order i.e.:
  // Example: assert math.digits(12345, base: 10) == [5,4,3,2,1]
  // You can also use it, with an explicit `reverse: true` parameter,
  // (it will do a reverse of the result array internally => slower):
  // Example: assert math.digits(12345, reverse: true) == [1,2,3,4,5]
  pub fn digits(num i64, params DigitParams) []int

  // dim returns the maximum of x-y and 0, with NaN propagation (Go's math.Dim).
  // Equal infinities return NaN. Non-positive differences return positive zero.
  pub fn dim(x f64, y f64) f64

  // divide_euclid returns the Euclidean version of the result of dividing numer to denom
  pub fn divide_euclid(numer T, denom T) DivResult[T]

  // divide_floored returns the floored version of the result of dividing numer to denom
  pub fn divide_floored(numer T, denom T) DivResult[T]

  // divide_truncated returns the truncated version of the result of dividing numer to denom
  pub fn divide_truncated(numer T, denom T) DivResult[T]

  // egcd returns (gcd(a, b), x, y) such that |a*x + b*y| = gcd(a, b)
  pub fn egcd(a i64, b i64) (i64, i64, i64)

  // erf returns the error function of x.
  //
  // special cases are:
  // - `erf(+inf) = 1`
  // - `erf(-inf) = -1`
  // - `erf(nan) = nan`
  pub fn erf(a f64) f64

  // erfc returns the complementary error function of x.
  //
  // special cases are:
  // - `erfc(+inf) = 0`
  // - `erfc(-inf) = 2`
  // - `erfc(nan) = nan`
  pub fn erfc(a f64) f64

  // exp returns e**x, the base-e exponential of x.
  //
  // special cases are:
  // - `exp(+inf) = +inf`
  // - `exp(nan) = nan`
  //
  // Very large values overflow to 0 or +inf.
  // Very small values underflow to 1.
  pub fn exp(x f64) f64

  // exp2 returns 2**x, the base-2 exponential of x.
  //
  // special cases are the same as exp.
  pub fn exp2(x f64) f64

  // exp_decay returns a frame independent exponential decay value between `a` and `b` using `delta_time_seconds`.
  // `decay` is supposed to be useful in the range 1.0 to 25.0. From slow to fast.
  // The function is a frame rate independent (approximation) of the well-known `lerp` or `mix` (linear interpolation) function.
  // It is ported to V from the pseudo code shown towards the end of the video https://youtu.be/LSNQuFEDOyQ?t=2977
  // NOTE: Thanks to Freya Holmér for the function and the work done in this field.
  pub fn exp_decay(a T, b T, decay f64, delta_time_seconds f64) T

  // expm1 calculates e**x - 1
  // special cases are:
  // - `expm1(+inf) = +inf`
  // - `expm1(-inf) = -1`
  // - `expm1(nan) = nan`
  // - `expm1(+/-0) = +/-0`
  pub fn expm1(x f64) f64

  // f32_bits returns the IEEE 754 binary representation of f,
  // with the sign bit of f and the result in the same bit position.
  // f32_bits(f32_from_bits(x)) == x.
  pub fn f32_bits(f f32) u32

  // f32_from_bits returns the floating-point number corresponding
  // to the IEEE 754 binary representation b, with the sign bit of b
  // and the result in the same bit position.
  // f32_from_bits(f32_bits(x)) == x.
  pub fn f32_from_bits(b u32) f32

  // f64_bits returns the IEEE 754 binary representation of f,
  // with the sign bit of f and the result in the same bit position,
  // and f64_bits(f64_from_bits(x)) == x.
  pub fn f64_bits(f f64) u64

  // f64_from_bits returns the floating-point number corresponding
  // to the IEEE 754 binary representation b, with the sign bit of b
  // and the result in the same bit position.
  // f64_from_bits(f64_bits(x)) == x.
  pub fn f64_from_bits(b u64) f64

  // factorial calculates the factorial of the provided value.
  // Non-integer values use gamma(n + 1); overflow returns positive infinity.
  pub fn factorial(n f64) f64

  // factoriali returns 1 for n <= 0 and -1 if the result is too large for a 64 bit integer
  pub fn factoriali(n int) i64

  // floor returns the greatest integer value less than or equal to x.
  //
  // special cases are:
  // - `floor(±0) = ±0`
  // - `floor(±inf) = ±inf`
  // - `floor(nan) = nan`
  pub fn floor(x f64) f64

  // floor_div returns x div y floored toward negative infinity, the quotient
  // counterpart of floor_mod, so that floor_div(x, y) * y + floor_mod(x, y) == x
  // (up to floating-point rounding), matching Python's floating-point //.
  pub fn floor_div(x f64, y f64) f64

  // floor_mod returns x mod y floored toward negative infinity, so the result
  // has the sign of y, including an exact zero (Python's floating-point %).
  pub fn floor_mod(x f64, y f64) f64

  // floorf returns the greatest integer value less than or equal to x.
  //
  // special cases are:
  // - `floor(±0) = ±0`
  // - `floor(±inf) = ±inf`
  // - `floor(nan) = nan`
  pub fn floorf(x f32) f32

  // fma returns x*y + z. The C backend overrides this with a single-rounded
  // math-library operation; other backends retain two ordinary rounded steps.
  pub fn fma(x f64, y f64, z f64) f64

  // fmod returns the floating-point remainder of number / denom (rounded towards zero)
  pub fn fmod(x f64, y f64) f64

  // frexp breaks f into a normalized fraction
  // and an integral power of two.
  // It returns frac and exp satisfying f == frac × 2**exp,
  // with the absolute value of frac in the interval [½, 1).
  //
  // special cases are:
  // - `frexp(±0) = ±0, 0`
  // - `frexp(±inf) = ±inf, 0`
  // - `frexp(nan) = nan, 0`
  pub fn frexp(x f64) (f64, int)

  // gamma returns the gamma function of x.
  //
  // special cases are:
  // - `gamma(+inf) = +inf`
  // - `gamma(+0) = +inf`
  // - `gamma(-0) = -inf`
  // - `gamma(x) = nan for integer x < 0`
  // - `gamma(-inf) = nan`
  // - `gamma(nan) = nan`
  pub fn gamma(a f64) f64

  // gcd calculates greatest common (positive) divisor (or zero if a and b are both zero).
  // It works on magnitudes in the u64 domain, so unlike plain negation it is
  // safe for minimum values; unrepresentable results saturate to the type
  // maximum. Supports int and signed/unsigned integer widths up to 64 bits.
  pub fn gcd(a T, b T) T

  // gcd_many returns the gcd of all values (0 for an empty input).
  pub fn gcd_many(values []T) T

  // get_high_word returns high part of the word of `f`.
  pub fn get_high_word(f f64) u32

  // hypot returns the hypotenuse of the triangle give two sides.
  //
  // special cases are:
  // - `hypot(±inf, y) = +inf`
  // - `hypot(x, ±inf) = +inf`
  // - `hypot(nan, y) = nan`
  // - `hypot(x, nan) = nan`
  pub fn hypot(x f64, y f64) f64

  // ilog_b returns the binary exponent of x as an integer.
  //
  // special cases are:
  // - `ilog_b(±inf) = max_i32`
  // - `ilog_b(0) = min_i32`
  // - `ilog_b(nan) = max_i32`
  pub fn ilog_b(x f64) int

  // inf returns positive infinity if sign >= 0, negative infinity if sign < 0.
  pub fn inf(sign int) f64

  // is_finite returns true if f is finite, i.e. neither infinite nor NaN.
  pub fn is_finite(f f64) bool

  // is_inf reports whether f is an infinity, according to sign.
  // If sign > 0, is_inf reports whether f is positive infinity.
  // If sign < 0, is_inf reports whether f is negative infinity.
  // If sign == 0, is_inf reports whether f is either infinity.
  pub fn is_inf(f f64, sign int) bool

  // is_nan reports whether f is an IEEE 754 ``not-a-number'' value.
  pub fn is_nan(f f64) bool

  // is_power_of_two reports whether n is a positive power of two (0 is not).
  pub fn is_power_of_two(n u64) bool

  // lcm calculates least common (non-negative) multiple.
  // Results too large to represent saturate to the type maximum instead of
  // overflowing. Supports int and signed/unsigned integer widths up to 64 bits.
  pub fn lcm(a T, b T) T

  // lcm_many returns the lcm of all values (1 for an empty input).
  pub fn lcm_many(values []T) T

  // ldexp calculates frac*(2**exp).
  pub fn ldexp(frac f64, exp int) f64

  // lgamma returns the natural logarithm of the absolute value of Gamma(x).
  // It is an alias of log_gamma, including its NaN, infinity, and pole behavior.
  pub fn lgamma(x f64) f64

  // log returns the natural logarithm of x
  //
  // Method :
  //   1. Argument Reduction: find k and f such that
  //                      x = 2^k * (1+f),
  //         where  sqrt(2)/2 < 1+f < sqrt(2) .
  //
  //   2. Approximation of log(1+f).
  //      Let s = f/(2+f) ; based on log(1+f) = log(1+s) - log(1-s)
  //               = 2s + 2/3 s**3 + 2/5 s**5 + .....,
  //               = 2s + s*R
  //      We use a special Remez algorithm on [0,0.1716] to generate
  //      a polynomial of degree 14 to approximate R The maximum error
  //      of this polynomial approximation is bounded by 2**-58.45. In
  //      other words,
  //                      2      4      6      8      10      12      14
  //          R(z) ~ Lg1*s +Lg2*s +Lg3*s +Lg4*s +Lg5*s  +Lg6*s  +Lg7*s
  //      (the values of Lg1 to Lg7 are listed in the program)
  //      and
  //          |      2          14          |     -58.45
  //          | Lg1*s +...+Lg7*s    -  R(z) | <= 2
  //          |                             |
  //      Note that 2s = f - s*f = f - hfsq + s*hfsq, where hfsq = f*f/2.
  //      In order to guarantee error in log below 1ulp, we compute log
  //      by
  //              log(1+f) = f - s*(f - R)        (if f is not too large)
  //              log(1+f) = f - (hfsq - s*(hfsq+R)).     (better accuracy)
  //
  //      3. Finally,  log(x) = k*ln2 + log(1+f).
  //                          = k*ln2_hi+(f-(hfsq-(s*(hfsq+R)+k*ln2_lo)))
  //         Here ln2 is split into two floating point number:
  //                      ln2_hi + ln2_lo,
  //         where n*ln2_hi is always exact for |n| < 2000.
  //
  // Special cases:
  //      log(x) is NaN with signal if x < 0 (including -inf) ;
  //      log(+inf) is +inf; log(0) is -inf with signal;
  //      log(NaN) is that NaN with no signal.
  //
  // Accuracy:
  //      according to an error analysis, the error is always less than
  //      1 ulp (unit in the last place).
  pub fn log(a f64) f64

  // log returns the natural logarithm of x (float64)
  pub fn log(x f64) f64

  // log10 returns the decimal logarithm of x.
  // The special cases are the same as for log.
  // log10(10**N) = N  for N=0,1,...,22.
  pub fn log10(x f64) f64

  // log1p returns log(1+x).
  pub fn log1p(x f64) f64

  // log2 returns the binary logarithm of x (float64).
  // The special cases are the same as for log. Exact powers of two return their exponent.
  pub fn log2(x f64) f64

  // log_b returns the binary exponent of x.
  //
  // special cases are:
  // - `log_b(±inf) = +inf`
  // - `log_b(0) = -inf`
  // - `log_b(nan) = nan`
  pub fn log_b(x f64) f64

  // log_factorial calculates the log-factorial of the provided value.
  pub fn log_factorial(n f64) f64

  // log_gamma returns the natural logarithm of the absolute value of Gamma(x).
  //
  // special cases are:
  // - `log_gamma(+inf) = +inf`
  // - `log_gamma(0) = +inf`
  // - `log_gamma(-integer) = +inf`
  // - `log_gamma(-inf) = +inf`
  // - `log_gamma(nan) = nan`
  pub fn log_gamma(x f64) f64

  // log_gamma_sign returns the natural logarithm and sign (-1 or +1) of Gamma(x)
  pub fn log_gamma_sign(a f64) (f64, int)

  // log_n returns log base b of x
  pub fn log_n(x f64, b f64) f64

  // logf returns the natural logarithm of x as an f32.
  // The special cases are the same as for log.
  pub fn logf(x f32) f32

  // max returns the maximum of `a` and `b`.
  // For floating point types, if either argument is NaN the result is NaN.
  pub fn max(a T, b T) T

  // maxof returns the maximum value of the type `T`
  pub fn maxof() T

  // min returns the minimum of `a` and `b`.
  // For floating point types, if either argument is NaN the result is NaN.
  pub fn min(a T, b T) T

  // minmax returns the minimum and maximum value of the two provided.
  pub fn minmax(a f64, b f64) (f64, f64)

  // minof returns the minimum value of the type `T`
  pub fn minof() T

  // mix performs a linear interpolation (LERP) mix between `start` and `end`, using `t` to weight between them.
  // `t` should be in the closed interval [0, 1].
  // For `t` == 0, the output is `x`.
  // Note: mix is calculated in such a way, that the output *will* be `y`, when `t` == 1.0 .
  // See: https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml
  // Also: https://en.wikipedia.org/wiki/Linear_interpolation .
  pub fn mix(start T, end T, t T) T

  // Floating-point mod function.
  // mod returns the floating-point remainder of x/y.
  // The magnitude of the result is less than y and its
  // sign agrees with that of x.
  //
  // special cases are:
  // - `mod(±inf, y) = nan`
  // - `mod(nan, y) = nan`
  // - `mod(x, 0) = nan`
  // - `mod(x, ±inf) = x`
  // - `mod(x, nan) = nan`
  pub fn mod(x f64, y f64) f64

  // modf returns integer and fractional floating-point numbers
  // that sum to f. Both values have the same sign as f.
  //
  // special cases are:
  // - `modf(±inf) = ±inf, nan`
  // - `modf(nan) = nan, nan`
  pub fn modf(f f64) (f64, f64)

  // modulo_euclid returns the Euclidean remainder of dividing numer to denom
  pub fn modulo_euclid(numer T, denom T) T

  // modulo_floored returns the floored remainder of dividing numer to denom
  pub fn modulo_floored(numer T, denom T) T

  // modulo_truncated returns the truncated remainder of dividing numer to denom
  pub fn modulo_truncated(numer T, denom T) T

  // nan returns an IEEE 754 ``not-a-number'' value.
  pub fn nan() f64

  // next_power_of_two returns the smallest power of two >= n (1 for n == 0).
  // Results above 2^63 saturate to 0, since 2^64 would not fit in u64.
  pub fn next_power_of_two(n u64) u64

  // nextafter returns the next representable f64 value after x towards y.
  //
  // special cases are:
  // - `nextafter(x, x)   = x`
  // - `nextafter(nan, y) = nan`
  // - `nextafter(x, nan) = nan`
  pub fn nextafter(x f64, y f64) f64

  // nextafter32 returns the next representable f32 value after x towards y.
  //
  // special cases are:
  // - `nextafter32(x, x)   = x`
  // - `nextafter32(nan, y) = nan`
  // - `nextafter32(x, nan) = nan`
  pub fn nextafter32(x f32, y f32) f32

  // normalize returns a normal number y and exponent exp
  // satisfying x == y × 2**exp. It assumes x is finite and non-zero.
  pub fn normalize(x f64) (f64, int)

  // pow returns the base x, raised to the provided power y. (float64)
  //
  // todo(playXE): make this function work on JS backend, probably problem of JS codegen that it does not work.
  pub fn pow(x f64, y f64) f64

  // pow10 returns 10**n, the base-10 exponential of n.
  //
  // special cases are:
  // - `pow10(n) =    0 for n < -323`
  // - `pow10(n) = +inf for n > 308`
  pub fn pow10(n int) f64

  // powf returns the base a, raised to the provided power b. (float32)
  pub fn powf(a f32, b f32) f32

  // powi returns base raised to power (a**b) as an integer (i64)
  //
  // special case:
  // powi(a, b) = -1 for a = 0 and b < 0
  pub fn powi(a i64, b i64) i64

  // q_sqrt computes an approximation of the inverse square root (1 / √x) using a fast
  // inverse square root algorithm. This method is often used in applications
  // where performance is crucial, such as in computer graphics or physics
  // simulations.
  // (This algorithm is inspired by the famous "fast inverse square root" code
  // used in the Quake III Arena game engine.)
  pub fn q_rsqrt(x f64) f64

  // radians converts an angle in degrees to a corresponding angle in radians.
  pub fn radians(degrees f64) f64

  // remainder returns the IEEE 754 remainder x - n*y, with n the nearest
  // integer to x/y, ties to even. Finite x and infinite y return x; zero y,
  // infinite x, or NaN operands return NaN. Zero results keep the sign of x.
  pub fn remainder(x f64, y f64) f64

  // remap the input `x`, from the range [`a`,`b`] to [`c`,`d`] .
  // Example: assert math.remap(20, 1, 100, 50, 5000) == 1000
  // Note: `a` should be != `b`.
  pub fn remap(x T, a T, b T, c T, d T) T

  // round returns the nearest integer, rounding half away from zero.
  //
  // special cases are:
  // - `round(±0) = ±0`
  // - `round(±inf) = ±inf`
  // - `round(nan) = nan`
  pub fn round(x f64) f64

  // Returns the rounded float, with sig_digits of precision.
  // i.e `assert round_sig(4.3239437319748394,6) == 4.323944`
  pub fn round_sig(x f64, sig_digits int) f64

  // round_to_even returns the nearest integer, rounding ties to even.
  //
  // special cases are:
  // - `round_to_even(±0) = ±0`
  // - `round_to_even(±inf) = ±inf`
  // - `round_to_even(nan) = nan`
  pub fn round_to_even(x f64) f64

  // saturating creates a Saturating[T] holding value.
  pub fn saturating(value T) Saturating[T]

  // scalbn scales x by FLT_RADIX raised to the power of n, returning the same as:
  // scalbn(x,n) = x * FLT_RADIX ** n
  pub fn scalbn(x f64, n_ int) f64

  // sign returns the corresponding sign -1.0, 1.0 of the provided number.
  // if n is not a number, its sign is nan too.
  pub fn sign(n f64) f64

  // signbit returns a value with the boolean representation of the sign for x
  pub fn signbit(x f64) bool

  // signi returns the corresponding sign -1, 1 of the provided number.
  pub fn signi(n f64) int

  // sin calculates sine in radians (float64)
  pub fn sin(a f64) f64

  // sin calculates the sine of the angle in radians
  pub fn sin(x f64) f64

  // sincos calculates the sine and cosine of the angle in radians
  pub fn sincos(x f64) (f64, f64)

  // sinf calculates sine in radians (float32)
  pub fn sinf(a f32) f32

  // sinh calculates hyperbolic sine.
  pub fn sinh(x_ f64) f64

  // smootherstep smoothly maps a value between `edge0` and `edge1`.
  // smootherstep is a 2nd order smoothing function, using a 5th order polynomial.
  // The 1st and 2nd order derivatives of the smootherstep function are 0 at both edges.
  // See also `smoothstep`, which is faster, but has just its gradient being 0 at both edges.
  // See also https://en.wikipedia.org/wiki/Smoothstep
  pub fn smootherstep(edge0 T, edge1 T, x T) T

  // smoothstep smoothly maps a value between `edge0` and `edge1`. It returns:
  // 0 if `x` is less than or equal to the left `edge0`,
  // 1 if `x` is greater than or equal to the right `edge`,
  // and smoothly interpolates, using a Hermite polynomial, between 0 and 1 otherwise.
  // The gradient of the smoothstep function is zero at both edges. This is convenient
  // for creating a sequence of transitions using smoothstep to interpolate each segment
  // as an alternative to using more sophisticated or expensive interpolation techniques.
  // `smoothstep` is a 1st order smoothing function, using a 3rd order polynomial.
  // See also `smootherstep`, which is slower, but nicer looking.
  // See also https://en.wikipedia.org/wiki/Smoothstep
  pub fn smoothstep(edge0 T, edge1 T, x T) T

  // sqrt returns the correctly rounded square root of a.
  //
  // special cases are:
  // - `sqrt(+inf) = +inf`
  // - `sqrt(±0) = ±0`
  // - `sqrt(x < 0) = nan`
  // - `sqrt(nan) = nan`
  pub fn sqrt(a f64) f64

  // sqrtf calculates square-root of the provided value. (float32)
  pub fn sqrtf(a f32) f32

  // sqrti calculates the integer square-root of the provided value. (i64)
  pub fn sqrti(a i64) i64

  // square returns the square of the argument x, i.e. x * x
  pub fn square(x T) T

  // tan calculates tangent of a number
  pub fn tan(a f64) f64

  // tanf calculates tangent. (float32)
  pub fn tanf(a f32) f32

  // tanh returns the hyperbolic tangent of x.
  //
  // special cases are:
  // - `tanh(±0) = ±0`
  // - `tanh(±inf) = ±1`
  // - `tanh(nan) = nan`
  pub fn tanh(x f64) f64

  // to_degrees converts radians to degrees: x * 180 / pi.
  pub fn to_degrees(radians f64) f64

  // to_radians converts degrees to radians: x * pi / 180.
  pub fn to_radians(degrees f64) f64

  // tolerance checks if the difference between `actual` and `expected` numbers, is less than or equal to the tolerance value `tol`.
  // Note: the `actual` and `expected` parameters are NOT symmetrical.
  // If you compare against a known expected number, put it in the *second* argument, especially if it is 0.
  pub fn tolerance(actual f64, expected f64, tol f64) bool

  // trunc returns the integer value of x.
  //
  // special cases are:
  // - `trunc(±0) = ±0`
  // - `trunc(±inf) = ±inf`
  // - `trunc(nan) = nan`
  pub fn trunc(x f64) f64

  // veryclose checks if a and b are within 4e-16 of each other
  // Note: the `actual` and `expected` parameters are NOT symmetrical.
  // If you compare against a known expected number, put it in the *second* argument, especially if it is 0.
  pub fn veryclose(actual f64, expected f64) bool

  // with_set_high_word sets high word of `f` to `lo`
  pub fn with_set_high_word(f f64, hi u32) f64

  // with_set_low_word sets low word of `f` to `lo`
  pub fn with_set_low_word(f f64, lo u32) f64

  // wrapping creates a Wrapping[T] holding value.
  pub fn wrapping(value T) Wrapping[T]

  // BezierPoint represents point coordinates as floating point numbers.
  // This type is used as the output of the cubic_bezier family of functions.
  pub struct BezierPoint {
  pub:
    // X of `BezierPoint`. Pass to `math.cubic_bezier()`.
    x f64
    // Y of `BezierPoint`. Pass to `math.cubic_bezier()`.
    y f64
  }
  // Options for digit in `math`. Pass to `math.digits()`.
  pub struct DigitParams {
  pub:

    // Defaults to `10` when omitted from the `DigitParams` initializer.
    base int
    // Controls reverse for `DigitParams`. Used by `digits()`.
    reverse bool
  }

  // DivResult[T] represents the result of an integer division (both quotient and remainder)
  // See also https://en.wikipedia.org/wiki/Modulo
  pub struct DivResult {
  pub:
    // Quot of `DivResult`. Returned by `math.divide_euclid()` and `math.divide_floored()`.
    quot T
    // Rem of `DivResult`. Returned by `math.divide_euclid()` and `math.divide_floored()`.
    rem T
  }

  // Saturating[T] is an integer wrapper with saturating arithmetic: results
  // that would overflow clamp to the type's minimum or maximum instead of
  // wrapping or panicking, in every build mode. It is the V-idiomatic
  // equivalent of Rust's `std::num::Saturating`.
  // Supported for the 8 fixed-width integer types (u8..u64, i8..i64).
  pub struct Saturating {
  pub:
    // Value stored in this `Saturating` entry, represented by `T`. Used by `str()` and `neg()`.
    value T
  }

  // Wrapping[T] is an integer wrapper with wraparound (modular) arithmetic:
  // results that would overflow wrap around instead of panicking or depending
  // on backend-specific behavior, in every build mode. It is the V-idiomatic
  // equivalent of Rust's `std::num::Wrapping`.
  // Supported for the 8 fixed-width integer types (u8..u64, i8..i64).
  pub struct Wrapping {
  pub:
    // Value stored in this `Wrapping` entry, represented by `T`. Used by `str()` and `neg()`.
    value T
  }
