/// Compute an inverse cosine in radians.
double acos(double x);

/// Compute an inverse sine in radians.
double asin(double x);

/// Compute an inverse tangent in radians.
double atan(double x);

/// Compute the cosine of an angle in radians.
double cos(double x);

/// Compute the sine of an angle in radians.
double sin(double x);

/// Compute the tangent of an angle in radians.
double tan(double x);
/// Inverse hyperbolic cosine for values at least one.
double acosh(double x);
/// Inverse hyperbolic sine.
double asinh(double x);
/// Inverse hyperbolic tangent for inputs strictly between -1 and 1.
double atanh(double x);
/// Hyperbolic cosine.
double cosh(double x);
/// Hyperbolic sine.
double sinh(double x);
/// Hyperbolic tangent.
double tanh(double x);

/// Raise Euler’s number to a power.
double exp(double x);
/// Raise two to the given power.
double exp2(double x);
/// Compute `exp(x) - 1` accurately for values close to zero.
double expm1(double x);
/// Natural logarithm of a positive input.
double log(double x);
/// Base-ten logarithm of a positive input.
double log10(double x);
/// Compute the natural logarithm of `1 + x` accurately near zero.
double log1p(double x);
/// Base-two logarithm of a positive input.
double log2(double x);
/// Extract the floating-point exponent using the implementation’s radix.
double logb(double x);
/// Real cube root, including for negative inputs.
double cbrt(double x);
/// Magnitude of the floating-point value.
double fabs(double x);

/// Compute a square root.
double sqrt(double x);
/// Evaluate the Gaussian error function.
double erf(double x);
/// Evaluate the complementary error function directly to avoid cancellation.
double erfc(double x);
/// Compute the natural logarithm of the absolute gamma function.
double lgamma(double x);
/// Evaluate the gamma function.
double tgamma(double x);

/// Round toward positive infinity.
double ceil(double x);

/// Round toward negative infinity.
double floor(double x);
/// Round using the current rounding mode without raising the inexact exception.
double nearbyint(double x);
/// Round using the current floating-point rounding mode.
double rint(double x);
/// Round to the nearest integer, taking half cases away from zero.
double round(double x);
/// Discard the fractional part toward zero.
double trunc(double x);
/// Angle of the vector `(x, y)` in radians, with the quadrant determined by both arguments.
double atan2(double x, double y);
/// Compute Euclidean length without undue intermediate overflow or underflow.
double hypot(double x, double y);

/// Raise the base to a power.
double pow(double x, double y);
/// Return the remainder after truncating the quotient toward zero.
double fmod(double x, double y);
/// Return the remainder after rounding the quotient to the nearest integer with ties to
/// even.
double remainder(double x, double y);
/// Combine the magnitude of the first number with the sign of the second.
double copysign(double x, double y);
/// Step one representable value from the first argument toward the second.
double nextafter(double x, double y);
/// Return the positive difference or zero when the second value is larger.
double fdim(double x, double y);
/// Select the greater numeric argument, ignoring a single NaN.
double fmax(double x, double y);
/// Select the lesser numeric argument, ignoring a single NaN.
double fmin(double x, double y);
/// Split into a normalized fraction and a power of two stored through the pointer.
double frexp(double x, int *exponent);
/// Scale the input by two raised to an integer power.
double ldexp(double x, int exponent);
/// Split into an integral part stored through the pointer and a fractional return value.
double modf(double x, double *whole);
/// Scale by an integer power of the floating-point radix.
double scalbn(double x, int exponent);
/// Scale by a long integer power of the floating-point radix.
double scalbln(double x, long exponent);
/// Step to the adjacent representable value in a direction specified with long double
/// precision.
double nexttoward(double x, long double y);
/// Compute the product plus the third argument with one rounding.
double fma(double x, double y, double z);
/// Extract the exponent as an integer using the implementation’s floating-point radix.
int ilogb(double x);
/// Round using the current floating-point rounding mode. Ensure the result fits in the
/// integer return type.
long lrint(double x);
/// Round using the current floating-point rounding mode. Ensure the result fits in the
/// integer return type.
long long llrint(double x);
/// Round to the nearest integer, taking half cases away from zero. Ensure the result fits
/// in the integer return type.
long lround(double x);
/// Round to the nearest integer, taking half cases away from zero. Ensure the result fits
/// in the integer return type.
long long llround(double x);
/// Inverse cosine in radians for input between -1 and 1.
float acosf(float x);
/// Inverse sine in radians for input between -1 and 1.
float asinf(float x);
/// Inverse tangent in radians.
float atanf(float x);
/// Cosine of an angle in radians.
float cosf(float x);
/// Sine of an angle in radians.
float sinf(float x);
/// Tangent of an angle in radians.
float tanf(float x);
/// Inverse hyperbolic cosine for values at least one.
float acoshf(float x);
/// Inverse hyperbolic sine.
float asinhf(float x);
/// Inverse hyperbolic tangent for inputs strictly between -1 and 1.
float atanhf(float x);
/// Hyperbolic cosine.
float coshf(float x);
/// Hyperbolic sine.
float sinhf(float x);
/// Hyperbolic tangent.
float tanhf(float x);
/// Raise e to the given power.
float expf(float x);
/// Raise two to the given power.
float exp2f(float x);
/// Compute `exp(x) - 1` accurately for values close to zero.
float expm1f(float x);
/// Natural logarithm of a positive input.
float logf(float x);
/// Base-ten logarithm of a positive input.
float log10f(float x);
/// Compute the natural logarithm of `1 + x` accurately near zero.
float log1pf(float x);
/// Base-two logarithm of a positive input.
float log2f(float x);
/// Extract the floating-point exponent using the implementation’s radix.
float logbf(float x);
/// Real cube root, including for negative inputs.
float cbrtf(float x);
/// Magnitude of the floating-point value.
float fabsf(float x);
/// Nonnegative square root.
float sqrtf(float x);
/// Evaluate the Gaussian error function.
float erff(float x);
/// Evaluate the complementary error function directly to avoid cancellation.
float erfcf(float x);
/// Compute the natural logarithm of the absolute gamma function.
float lgammaf(float x);
/// Evaluate the gamma function.
float tgammaf(float x);
/// Round toward positive infinity.
float ceilf(float x);
/// Round toward negative infinity.
float floorf(float x);
/// Round using the current rounding mode without raising the inexact exception.
float nearbyintf(float x);
/// Round using the current floating-point rounding mode.
float rintf(float x);
/// Round to the nearest integer, taking half cases away from zero.
float roundf(float x);
/// Discard the fractional part toward zero.
float truncf(float x);
/// Angle of the vector `(x, y)` in radians, with the quadrant determined by both arguments.
float atan2f(float x, float y);
/// Compute Euclidean length without undue intermediate overflow or underflow.
float hypotf(float x, float y);
/// Raise the first argument to the power of the second.
float powf(float x, float y);
/// Return the remainder after truncating the quotient toward zero.
float fmodf(float x, float y);
/// Return the remainder after rounding the quotient to the nearest integer with ties to
/// even.
float remainderf(float x, float y);
/// Combine the magnitude of the first number with the sign of the second.
float copysignf(float x, float y);
/// Step one representable value from the first argument toward the second.
float nextafterf(float x, float y);
/// Return the positive difference or zero when the second value is larger.
float fdimf(float x, float y);
/// Select the greater numeric argument, ignoring a single NaN.
float fmaxf(float x, float y);
/// Select the lesser numeric argument, ignoring a single NaN.
float fminf(float x, float y);
/// Split into a normalized fraction and a power of two stored through the pointer.
float frexpf(float x, int *exponent);
/// Scale the input by two raised to an integer power.
float ldexpf(float x, int exponent);
/// Split into an integral part stored through the pointer and a fractional return value.
float modff(float x, float *whole);
/// Scale by an integer power of the floating-point radix.
float scalbnf(float x, int exponent);
/// Scale by a long integer power of the floating-point radix.
float scalblnf(float x, long exponent);
/// Step to the adjacent representable value in a direction specified with long double
/// precision.
float nexttowardf(float x, long double y);
/// Compute the product plus the third argument with one rounding.
float fmaf(float x, float y, float z);
/// Extract the exponent as an integer using the implementation’s floating-point radix.
int ilogbf(float x);
/// Round using the current floating-point rounding mode. Ensure the result fits in the
/// integer return type.
long lrintf(float x);
/// Round using the current floating-point rounding mode. Ensure the result fits in the
/// integer return type.
long long llrintf(float x);
/// Round to the nearest integer, taking half cases away from zero. Ensure the result fits
/// in the integer return type.
long lroundf(float x);
/// Round to the nearest integer, taking half cases away from zero. Ensure the result fits
/// in the integer return type.
long long llroundf(float x);
/// Inverse cosine in radians for input between -1 and 1.
long double acosl(long double x);
/// Inverse sine in radians for input between -1 and 1.
long double asinl(long double x);
/// Inverse tangent in radians.
long double atanl(long double x);
/// Cosine of an angle in radians.
long double cosl(long double x);
/// Sine of an angle in radians.
long double sinl(long double x);
/// Tangent of an angle in radians.
long double tanl(long double x);
/// Inverse hyperbolic cosine for values at least one.
long double acoshl(long double x);
/// Inverse hyperbolic sine.
long double asinhl(long double x);
/// Inverse hyperbolic tangent for inputs strictly between -1 and 1.
long double atanhl(long double x);
/// Hyperbolic cosine.
long double coshl(long double x);
/// Hyperbolic sine.
long double sinhl(long double x);
/// Hyperbolic tangent.
long double tanhl(long double x);
/// Raise e to the given power.
long double expl(long double x);
/// Raise two to the given power.
long double exp2l(long double x);
/// Compute `exp(x) - 1` accurately for values close to zero.
long double expm1l(long double x);
/// Natural logarithm of a positive input.
long double logl(long double x);
/// Base-ten logarithm of a positive input.
long double log10l(long double x);
/// Compute the natural logarithm of `1 + x` accurately near zero.
long double log1pl(long double x);
/// Base-two logarithm of a positive input.
long double log2l(long double x);
/// Extract the floating-point exponent using the implementation’s radix.
long double logbl(long double x);
/// Real cube root, including for negative inputs.
long double cbrtl(long double x);
/// Magnitude of the floating-point value.
long double fabsl(long double x);
/// Nonnegative square root.
long double sqrtl(long double x);
/// Evaluate the Gaussian error function.
long double erfl(long double x);
/// Evaluate the complementary error function directly to avoid cancellation.
long double erfcl(long double x);
/// Compute the natural logarithm of the absolute gamma function.
long double lgammal(long double x);
/// Evaluate the gamma function.
long double tgammal(long double x);
/// Round toward positive infinity.
long double ceill(long double x);
/// Round toward negative infinity.
long double floorl(long double x);
/// Round using the current rounding mode without raising the inexact exception.
long double nearbyintl(long double x);
/// Round using the current floating-point rounding mode.
long double rintl(long double x);
/// Round to the nearest integer, taking half cases away from zero.
long double roundl(long double x);
/// Discard the fractional part toward zero.
long double truncl(long double x);
/// Angle of the vector `(x, y)` in radians, with the quadrant determined by both arguments.
long double atan2l(long double x, long double y);
/// Compute Euclidean length without undue intermediate overflow or underflow.
long double hypotl(long double x, long double y);
/// Raise the first argument to the power of the second.
long double powl(long double x, long double y);
/// Return the remainder after truncating the quotient toward zero.
long double fmodl(long double x, long double y);
/// Return the remainder after rounding the quotient to the nearest integer with ties to
/// even.
long double remainderl(long double x, long double y);
/// Combine the magnitude of the first number with the sign of the second.
long double copysignl(long double x, long double y);
/// Step one representable value from the first argument toward the second.
long double nextafterl(long double x, long double y);
/// Return the positive difference or zero when the second value is larger.
long double fdiml(long double x, long double y);
/// Select the greater numeric argument, ignoring a single NaN.
long double fmaxl(long double x, long double y);
/// Select the lesser numeric argument, ignoring a single NaN.
long double fminl(long double x, long double y);
/// Split into a normalized fraction and a power of two stored through the pointer.
long double frexpl(long double x, int *exponent);
/// Scale the input by two raised to an integer power.
long double ldexpl(long double x, int exponent);
/// Split into an integral part stored through the pointer and a fractional return value.
long double modfl(long double x, long double *whole);
/// Scale by an integer power of the floating-point radix.
long double scalbnl(long double x, int exponent);
/// Scale by a long integer power of the floating-point radix.
long double scalblnl(long double x, long exponent);
/// Step to the adjacent representable value in a direction specified with long double
/// precision.
long double nexttowardl(long double x, long double y);
/// Compute the product plus the third argument with one rounding.
long double fmal(long double x, long double y, long double z);
/// Extract the exponent as an integer using the implementation’s floating-point radix.
int ilogbl(long double x);
/// Round using the current floating-point rounding mode. Ensure the result fits in the
/// integer return type.
long lrintl(long double x);
/// Round using the current floating-point rounding mode. Ensure the result fits in the
/// integer return type.
long long llrintl(long double x);
/// Round to the nearest integer, taking half cases away from zero. Ensure the result fits
/// in the integer return type.
long lroundl(long double x);
/// Round to the nearest integer, taking half cases away from zero. Ensure the result fits
/// in the integer return type.
long long llroundl(long double x);
/// Positive floating-point infinity on implementations that support it.
#define INFINITY
/// Quiet floating-point NaN. Test with `isnan` because NaN compares unequal even to itself.
#define NAN
/// Overflow result used by double-precision math functions. Check their error reporting
/// contract.
#define HUGE_VAL
