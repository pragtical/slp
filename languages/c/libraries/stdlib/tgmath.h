/// **C23** Test the revision after including `<tgmath.h>`. C23 sets this macro
/// to `202311L`.
#define __STDC_VERSION_TGMATH_H__

/// **C99** Return the magnitude, the distance from zero in the complex plane.
/// Real arguments select the real function. A complex argument selects the
/// complex variant.
#define fabs(x)

/// **C99** Return the principal inverse cosine in radians. Real arguments
/// select the real function. A complex argument selects the complex variant.
#define acos(x)

/// **C99** Return the principal inverse hyperbolic cosine. Real arguments
/// select the real function. A complex argument selects the complex variant.
#define acosh(x)

/// **C99** Return the phase in radians between −π and π. Requires complex
/// support. The argument determines the precision.
#define carg(x)

/// **C99** Return the principal inverse sine in radians. Real arguments select
/// the real function. A complex argument selects the complex variant.
#define asin(x)

/// **C99** Return the inverse hyperbolic sine on the principal branch. Real
/// arguments select the real function. A complex argument selects the complex
/// variant.
#define asinh(x)

/// **C99** Return the principal inverse tangent in radians. Real arguments
/// select the real function. A complex argument selects the complex variant.
#define atan(x)

/// **C99** Return the principal inverse hyperbolic tangent, with poles at −1
/// and 1. Real arguments select the real function. A complex argument selects
/// the complex variant.
#define atanh(x)

/// **C99** Return the conjugate by reversing the sign of the imaginary
/// component. Requires complex support. The argument determines the precision.
#define conj(x)

/// **C99** Return the cosine of an angle in radians. Real arguments select the
/// real function. A complex argument selects the complex variant.
#define cos(x)

/// **C99** Return the hyperbolic cosine. Real arguments select the real
/// function. A complex argument selects the complex variant.
#define cosh(x)

/// **C99** Raise Euler's number to the supplied power. Real arguments select
/// the real function. A complex argument selects the complex variant.
#define exp(x)

/// **C99** Extract the imaginary component as a real number. Requires complex
/// support. The argument determines the precision.
#define cimag(x)

/// **C99** Return the principal natural logarithm. Zero is a pole. Real
/// arguments select the real function. A complex argument selects the complex
/// variant.
#define log(x)

/// **C99** Raise the base to the given exponent on the principal branch. Real
/// arguments select the real function. A complex argument selects the complex
/// variant.
#define pow(x, y)

/// **C99** Project onto the Riemann sphere. Infinite inputs map to positive
/// real infinity with signed imaginary zero. Requires complex support. The
/// argument determines the precision.
#define cproj(x)

/// **C99** Extract the real component without changing its precision. Requires
/// complex support. The argument determines the precision.
#define creal(x)

/// **C99** Return the sine of an angle in radians. Real arguments select the
/// real function. A complex argument selects the complex variant.
#define sin(x)

/// **C99** Return the hyperbolic sine. Real arguments select the real function.
/// A complex argument selects the complex variant.
#define sinh(x)

/// **C99** Return the principal square root with nonnegative real part. Real
/// arguments select the real function. A complex argument selects the complex
/// variant.
#define sqrt(x)

/// **C99** Return the tangent of an angle in radians. Real arguments select the
/// real function. A complex argument selects the complex variant.
#define tan(x)

/// **C99** Return the hyperbolic tangent. Real arguments select the real
/// function. A complex argument selects the complex variant.
#define tanh(x)

/// **C99** Return the remainder of x divided by y. Store the sign and at least
/// three low quotient bits through the int pointer quo. Use a nonzero y.
#define remquo(x, y, quo)

/// **C99** Angle of the vector `(x, y)` in radians, with the quadrant
/// determined by both arguments. When all generic inputs have type `float`,
/// this calls `atan2f`.
#define atan2(x, y)

/// **C99** Real cube root, including for negative inputs. When all generic
/// inputs have type `float`, this calls `cbrtf`.
#define cbrt(x)

/// **C99** Round toward positive infinity. When all generic inputs have type
/// `float`, this calls `ceilf`.
#define ceil(x)

/// **C99** Combine the magnitude of the first number with the sign of the
/// second. When all generic inputs have type `float`, this calls `copysignf`.
#define copysign(x, y)

/// **C99** Evaluate the complementary error function directly to avoid
/// cancellation. When all generic inputs have type `float`, this calls `erfcf`.
#define erfc(x)

/// **C99** Evaluate the Gaussian error function. When all generic inputs have
/// type `float`, this calls `erff`.
#define erf(x)

/// **C99** Raise two to the given power. When all generic inputs have type
/// `float`, this calls `exp2f`.
#define exp2(x)

/// **C99** Compute `exp(x) - 1` accurately for values close to zero. When all
/// generic inputs have type `float`, this calls `expm1f`.
#define expm1(x)

/// **C99** Return the positive difference or zero when the second value is
/// larger. When all generic inputs have type `float`, this calls `fdimf`.
#define fdim(x, y)

/// **C99** Round toward negative infinity. When all generic inputs have type
/// `float`, this calls `floorf`.
#define floor(x)

/// **C99** Select the greater numeric argument, ignoring a single NaN. When all
/// generic inputs have type `float`, this calls `fmaxf`.
#define fmax(x, y)

/// **C99** Compute the product plus the third argument with one rounding. When
/// all generic inputs have type `float`, this calls `fmaf`.
#define fma(x, y, z)

/// **C99** Select the lesser numeric argument, ignoring a single NaN. When all
/// generic inputs have type `float`, this calls `fminf`.
#define fmin(x, y)

/// **C99** Return the remainder after truncating the quotient toward zero. When
/// all generic inputs have type `float`, this calls `fmodf`.
#define fmod(x, y)

/// **C99** Split into a normalized fraction and a power of two stored through
/// the pointer. When all generic inputs have type `float`, this calls `frexpf`.
#define frexp(x, exponent)

/// **C99** Compute Euclidean length without undue intermediate overflow or
/// underflow. When all generic inputs have type `float`, this calls `hypotf`.
#define hypot(x, y)

/// **C99** Extract the exponent as an integer using the implementation’s
/// floating-point radix. When all generic inputs have type `float`, this calls
/// `ilogbf`.
#define ilogb(x)

/// **C99** Scale the input by two raised to an integer power. When all generic
/// inputs have type `float`, this calls `ldexpf`.
#define ldexp(x, exponent)

/// **C99** Compute the natural logarithm of the absolute gamma function. When
/// all generic inputs have type `float`, this calls `lgammaf`.
#define lgamma(x)

/// **C99** Round using the current floating-point rounding mode. Ensure the
/// result fits in the integer return type. When all generic inputs have type
/// `float`, this calls `llrintf`.
#define llrint(x)

/// **C99** Round to the nearest integer, taking half cases away from zero.
/// Ensure the result fits in the integer return type. When all generic inputs
/// have type `float`, this calls `llroundf`.
#define llround(x)

/// **C99** Base-ten logarithm of a positive input. When all generic inputs have
/// type `float`, this calls `log10f`.
#define log10(x)

/// **C99** Compute the natural logarithm of `1 + x` accurately near zero. When
/// all generic inputs have type `float`, this calls `log1pf`.
#define log1p(x)

/// **C99** Base-two logarithm of a positive input. When all generic inputs have
/// type `float`, this calls `log2f`.
#define log2(x)

/// **C99** Extract the floating-point exponent using the implementation’s
/// radix. When all generic inputs have type `float`, this calls `logbf`.
#define logb(x)

/// **C99** Round using the current floating-point rounding mode. Ensure the
/// result fits in the integer return type. When all generic inputs have type
/// `float`, this calls `lrintf`.
#define lrint(x)

/// **C99** Round to the nearest integer, taking half cases away from zero.
/// Ensure the result fits in the integer return type. When all generic inputs
/// have type `float`, this calls `lroundf`.
#define lround(x)

/// **C99** Round using the current rounding mode without raising the inexact
/// exception. When all generic inputs have type `float`, this calls
/// `nearbyintf`.
#define nearbyint(x)

/// **C99** Step one representable value from the first argument toward the
/// second. When all generic inputs have type `float`, this calls `nextafterf`.
#define nextafter(x, y)

/// **C99** Step to the adjacent representable value in a direction specified
/// with long double precision. When all generic inputs have type `float`, this
/// calls `nexttowardf`.
#define nexttoward(x, y)

/// **C99** Return the remainder after rounding the quotient to the nearest
/// integer with ties to even. When all generic inputs have type `float`, this
/// calls `remainderf`.
#define remainder(x, y)

/// **C99** Round using the current floating-point rounding mode. When all
/// generic inputs have type `float`, this calls `rintf`.
#define rint(x)

/// **C99** Round to the nearest integer, taking half cases away from zero. When
/// all generic inputs have type `float`, this calls `roundf`.
#define round(x)

/// **C99** Scale by a long integer power of the floating-point radix. When all
/// generic inputs have type `float`, this calls `scalblnf`.
#define scalbln(x, exponent)

/// **C99** Scale by an integer power of the floating-point radix. When all
/// generic inputs have type `float`, this calls `scalbnf`.
#define scalbn(x, exponent)

/// **C99** Evaluate the gamma function. When all generic inputs have type
/// `float`, this calls `tgammaf`.
#define tgamma(x)

/// **C99** Discard the fractional part toward zero. When all generic inputs
/// have type `float`, this calls `truncf`.
#define trunc(x)

/// **C23** Return the inverse cosine divided by π for inputs in [−1, 1]. The
/// real input selects the precision.
#define acospi(x)

/// **C23** Return the inverse sine divided by π for inputs in [−1, 1]. The
/// real input selects the precision.
#define asinpi(x)

/// **C23** Return the inverse tangent in units of π. The real input selects
/// the precision.
#define atanpi(x)

/// **C23** Return the quadrant-aware angle of the point (x, y) in units of π.
/// The real input selects the precision.
#define atan2pi(y, x)

/// **C23** Compute (1 + x) raised to integer n, for example `compoundn(0.04,
/// 5)` for compound growth. The real input selects the precision.
#define compoundn(x, n)

/// **C23** Return the cosine of π times the input. Try `cospi(0.5)`. The real
/// input selects the precision.
#define cospi(x)

/// **C23** Return the sine of π times the input. Try `sinpi(0.5)`. The real
/// input selects the precision.
#define sinpi(x)

/// **C23** Return the tangent of π times the input. Half-integers are poles.
/// The real input selects the precision.
#define tanpi(x)

/// **C23** Compute the natural logarithm of 1 + x accurately near zero. The
/// real input selects the precision.
#define logp1(x)

/// **C23** Extract the binary scaling exponent as a long long integer. The real
/// input selects the precision.
#define llogb(x)

/// **C23** Return the next representable value toward positive infinity. The
/// real input selects the precision.
#define nextup(x)

/// **C23** Return the next representable value toward negative infinity. The
/// real input selects the precision.
#define nextdown(x)

/// **C23** Raise the base x to a signed integer exponent n. The real input
/// selects the precision.
#define pown(x, n)

/// **C23** Compute x raised to y using a nonnegative base. The real input
/// selects the precision.
#define powr(x, y)

/// **C23** Compute the real nth root. Use an odd n for a negative input. The
/// real input selects the precision.
#define rootn(x, n)

/// **C23** Compute the reciprocal square root. Zero is a pole. The real input
/// selects the precision.
#define rsqrt(x)

/// **C23** Round to the nearest integer, breaking ties toward an even value.
/// The result is floating-point. The real input selects the precision.
#define roundeven(x)

/// **C23** Raise ten to the supplied power. The real input selects the
/// precision.
#define exp10(x)

/// **C23** Compute 10 raised to x minus one with extra accuracy near zero.
#define exp10m1(x)

/// **C23** Compute the base-10 logarithm of 1 + x accurately near zero.
#define log10p1(x)

/// **C23** Compute 2 raised to x minus one with extra accuracy near zero.
#define exp2m1(x)

/// **C23** Compute the base-2 logarithm of 1 + x accurately near zero.
#define log2p1(x)

/// **C23** Select the maximum of two real arguments. Propagate a NaN input.
#define fmaximum(x, y)

/// **C23** Select the maximum by magnitude of two real arguments. Propagate a
/// NaN input.
#define fmaximum_mag(x, y)

/// **C23** Select the maximum of two real arguments. Prefer the numeric
/// argument when exactly one input is NaN.
#define fmaximum_num(x, y)

/// **C23** Select the maximum by magnitude of two real arguments. Prefer the
/// numeric argument when exactly one input is NaN.
#define fmaximum_mag_num(x, y)

/// **C23** Select the minimum of two real arguments. Propagate a NaN input.
#define fminimum(x, y)

/// **C23** Select the minimum by magnitude of two real arguments. Propagate a
/// NaN input.
#define fminimum_mag(x, y)

/// **C23** Select the minimum of two real arguments. Prefer the numeric
/// argument when exactly one input is NaN.
#define fminimum_num(x, y)

/// **C23** Select the minimum by magnitude of two real arguments. Prefer the
/// numeric argument when exactly one input is NaN.
#define fminimum_mag_num(x, y)

/// **C23** Convert to a signed integer of the specified width, using the
/// rounding direction selected by `round`. Suppress the inexact exception.
#define fromfp(x, round, width)

/// **C23** Convert to a signed integer of the specified width, using the
/// rounding direction selected by `round`. Report inexact conversions.
#define fromfpx(x, round, width)

/// **C23** Convert to a unsigned integer of the specified width, using the
/// rounding direction selected by `round`. Suppress the inexact exception.
#define ufromfp(x, round, width)

/// **C23** Convert to a unsigned integer of the specified width, using the
/// rounding direction selected by `round`. Report inexact conversions.
#define ufromfpx(x, round, width)

/// **C23** Add the operands and round the result to `float`.
#define fadd(x, y)

/// **C23** Subtract y from x and round the result to `float`.
#define fsub(x, y)

/// **C23** Multiply the operands and round the result to `float`.
#define fmul(x, y)

/// **C23** Divide x by y and round the result to `float`.
#define fdiv(x, y)

/// **C23** Compute x × y + z with a single rounding and round the result to
/// `float`.
#define ffma(x, y, z)

/// **C23** Compute the square root and round the result to `float`.
#define fsqrt(x)

/// **C23** Add the operands and round the result to `double`.
#define dadd(x, y)

/// **C23** Subtract y from x and round the result to `double`.
#define dsub(x, y)

/// **C23** Multiply the operands and round the result to `double`.
#define dmul(x, y)

/// **C23** Divide x by y and round the result to `double`.
#define ddiv(x, y)

/// **C23** Compute x × y + z with a single rounding and round the result to
/// `double`.
#define dfma(x, y, z)

/// **C23** Compute the square root and round the result to `double`.
#define dsqrt(x)

/// **C23** Add the operands and round the result to `_Decimal32`. Requires
/// decimal floating-point support.
#define d32add(x, y)

/// **C23** Subtract y from x and round the result to `_Decimal32`. Requires
/// decimal floating-point support.
#define d32sub(x, y)

/// **C23** Multiply the operands and round the result to `_Decimal32`. Requires
/// decimal floating-point support.
#define d32mul(x, y)

/// **C23** Divide x by y and round the result to `_Decimal32`. Requires decimal
/// floating-point support.
#define d32div(x, y)

/// **C23** Compute x × y + z with a single rounding and round the result to
/// `_Decimal32`. Requires decimal floating-point support.
#define d32fma(x, y, z)

/// **C23** Compute the square root and round the result to `_Decimal32`.
/// Requires decimal floating-point support.
#define d32sqrt(x)

/// **C23** Add the operands and round the result to `_Decimal64`. Requires
/// decimal floating-point support.
#define d64add(x, y)

/// **C23** Subtract y from x and round the result to `_Decimal64`. Requires
/// decimal floating-point support.
#define d64sub(x, y)

/// **C23** Multiply the operands and round the result to `_Decimal64`. Requires
/// decimal floating-point support.
#define d64mul(x, y)

/// **C23** Divide x by y and round the result to `_Decimal64`. Requires decimal
/// floating-point support.
#define d64div(x, y)

/// **C23** Compute x × y + z with a single rounding and round the result to
/// `_Decimal64`. Requires decimal floating-point support.
#define d64fma(x, y, z)

/// **C23** Compute the square root and round the result to `_Decimal64`.
/// Requires decimal floating-point support.
#define d64sqrt(x)

/// **C23** Round x to the quantum of y. Requires decimal floating-point
/// support.
#define quantize(x, y)

/// **C23** Test whether the operands have the same quantum. Requires decimal
/// floating-point support.
#define samequantum(x, y)

/// **C23** Return a positive unit with the same quantum exponent as x. Requires
/// decimal floating-point support.
#define quantum(x)

/// **C23** Return the quantum exponent of a finite value as a long long
/// integer. Requires decimal floating-point support.
#define llquantexp(x)
