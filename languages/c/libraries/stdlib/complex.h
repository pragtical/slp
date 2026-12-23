/// **C23** Test the revision after including `<complex.h>`. C23 sets this macro
/// to `202311L`.
#define __STDC_VERSION_COMPLEX_H__

/// **C99** Spell `_Complex` in a type declaration such as `double complex z = 1
/// + I;`.
#define complex

/// **C99** Imaginary unit of type `float complex`. Prefer `I` for portable
/// expressions.
#define _Complex_I

/// **C99** Optional alias for `_Imaginary`. Use `complex` on implementations
/// without imaginary types.
#define imaginary

/// **C99** Imaginary unit of type `float imaginary`, available only with
/// imaginary type support.
#define _Imaginary_I

/// **C99** Imaginary unit. Form a value with `3.0 + 4.0 * I` or use `CMPLX` to
/// preserve signed zeros.
#define I

/// **C11** Form a `double complex` from real `x` and imaginary `y`. Use
/// `CMPLX(1, -0.0)` to preserve the sign of zero.
#define CMPLX(x, y) ((double complex)0)

/// **C99** Return the magnitude, the distance from zero in the complex plane.
/// For example, `cabs(1 + I)`.
double cabs(double complex z);

/// **C99** Return the principal inverse cosine in radians. For example,
/// `cacos(1 + I)`.
double complex cacos(double complex z);

/// **C99** Return the principal inverse hyperbolic cosine. For example,
/// `cacosh(1 + I)`.
double complex cacosh(double complex z);

/// **C99** Return the phase in radians between −π and π. For example,
/// `carg(1 + I)`.
double carg(double complex z);

/// **C99** Return the principal inverse sine in radians. For example, `casin(1
/// + I)`.
double complex casin(double complex z);

/// **C99** Return the inverse hyperbolic sine on the principal branch. For
/// example, `casinh(1 + I)`.
double complex casinh(double complex z);

/// **C99** Return the principal inverse tangent in radians. For example,
/// `catan(1 + I)`.
double complex catan(double complex z);

/// **C99** Return the principal inverse hyperbolic tangent, with poles at −1
/// and 1. For example, `catanh(1 + I)`.
double complex catanh(double complex z);

/// **C99** Return the conjugate by reversing the sign of the imaginary
/// component. For example, `conj(1 + I)`.
double complex conj(double complex z);

/// **C99** Return the cosine of an angle in radians. For example, `ccos(1 +
/// I)`.
double complex ccos(double complex z);

/// **C99** Return the hyperbolic cosine. For example, `ccosh(1 + I)`.
double complex ccosh(double complex z);

/// **C99** Raise Euler's number to the supplied power. For example, `cexp(1 +
/// I)`.
double complex cexp(double complex z);

/// **C99** Extract the imaginary component as a real number. For example,
/// `cimag(1 + I)`.
double cimag(double complex z);

/// **C99** Return the principal natural logarithm. Zero is a pole. For example,
/// `clog(1 + I)`.
double complex clog(double complex z);

/// **C99** Raise the base to the given exponent on the principal branch. For
/// example, `cpow(1 + I, 2)`.
double complex cpow(double complex x, double complex y);

/// **C99** Project onto the Riemann sphere. Infinite inputs map to positive
/// real infinity with signed imaginary zero. For example, `cproj(1 + I)`.
double complex cproj(double complex z);

/// **C99** Extract the real component without changing its precision. For
/// example, `creal(1 + I)`.
double creal(double complex z);

/// **C99** Return the sine of an angle in radians. For example, `csin(1 + I)`.
double complex csin(double complex z);

/// **C99** Return the hyperbolic sine. For example, `csinh(1 + I)`.
double complex csinh(double complex z);

/// **C99** Return the principal square root with nonnegative real part. For
/// example, `csqrt(1 + I)`.
double complex csqrt(double complex z);

/// **C99** Return the tangent of an angle in radians. For example, `ctan(1 +
/// I)`.
double complex ctan(double complex z);

/// **C99** Return the hyperbolic tangent. For example, `ctanh(1 + I)`.
double complex ctanh(double complex z);

/// **C11** Form a `float complex` from real `x` and imaginary `y`. Use
/// `CMPLXF(1, -0.0)` to preserve the sign of zero.
#define CMPLXF(x, y) ((float complex)0)

/// **C99** Return the magnitude, the distance from zero in the complex plane.
/// For example, `cabsf(1 + I)`.
float cabsf(float complex z);

/// **C99** Return the principal inverse cosine in radians. For example,
/// `cacosf(1 + I)`.
float complex cacosf(float complex z);

/// **C99** Return the principal inverse hyperbolic cosine. For example,
/// `cacoshf(1 + I)`.
float complex cacoshf(float complex z);

/// **C99** Return the phase in radians between −π and π. For example,
/// `cargf(1 + I)`.
float cargf(float complex z);

/// **C99** Return the principal inverse sine in radians. For example, `casinf(1
/// + I)`.
float complex casinf(float complex z);

/// **C99** Return the inverse hyperbolic sine on the principal branch. For
/// example, `casinhf(1 + I)`.
float complex casinhf(float complex z);

/// **C99** Return the principal inverse tangent in radians. For example,
/// `catanf(1 + I)`.
float complex catanf(float complex z);

/// **C99** Return the principal inverse hyperbolic tangent, with poles at −1
/// and 1. For example, `catanhf(1 + I)`.
float complex catanhf(float complex z);

/// **C99** Return the conjugate by reversing the sign of the imaginary
/// component. For example, `conjf(1 + I)`.
float complex conjf(float complex z);

/// **C99** Return the cosine of an angle in radians. For example, `ccosf(1 +
/// I)`.
float complex ccosf(float complex z);

/// **C99** Return the hyperbolic cosine. For example, `ccoshf(1 + I)`.
float complex ccoshf(float complex z);

/// **C99** Raise Euler's number to the supplied power. For example, `cexpf(1 +
/// I)`.
float complex cexpf(float complex z);

/// **C99** Extract the imaginary component as a real number. For example,
/// `cimagf(1 + I)`.
float cimagf(float complex z);

/// **C99** Return the principal natural logarithm. Zero is a pole. For example,
/// `clogf(1 + I)`.
float complex clogf(float complex z);

/// **C99** Raise the base to the given exponent on the principal branch. For
/// example, `cpowf(1 + I, 2)`.
float complex cpowf(float complex x, float complex y);

/// **C99** Project onto the Riemann sphere. Infinite inputs map to positive
/// real infinity with signed imaginary zero. For example, `cprojf(1 + I)`.
float complex cprojf(float complex z);

/// **C99** Extract the real component without changing its precision. For
/// example, `crealf(1 + I)`.
float crealf(float complex z);

/// **C99** Return the sine of an angle in radians. For example, `csinf(1 + I)`.
float complex csinf(float complex z);

/// **C99** Return the hyperbolic sine. For example, `csinhf(1 + I)`.
float complex csinhf(float complex z);

/// **C99** Return the principal square root with nonnegative real part. For
/// example, `csqrtf(1 + I)`.
float complex csqrtf(float complex z);

/// **C99** Return the tangent of an angle in radians. For example, `ctanf(1 +
/// I)`.
float complex ctanf(float complex z);

/// **C99** Return the hyperbolic tangent. For example, `ctanhf(1 + I)`.
float complex ctanhf(float complex z);

/// **C11** Form a `long double complex` from real `x` and imaginary `y`. Use
/// `CMPLXL(1, -0.0)` to preserve the sign of zero.
#define CMPLXL(x, y) ((long double complex)0)

/// **C99** Return the magnitude, the distance from zero in the complex plane.
/// For example, `cabsl(1 + I)`.
long double cabsl(long double complex z);

/// **C99** Return the principal inverse cosine in radians. For example,
/// `cacosl(1 + I)`.
long double complex cacosl(long double complex z);

/// **C99** Return the principal inverse hyperbolic cosine. For example,
/// `cacoshl(1 + I)`.
long double complex cacoshl(long double complex z);

/// **C99** Return the phase in radians between −π and π. For example,
/// `cargl(1 + I)`.
long double cargl(long double complex z);

/// **C99** Return the principal inverse sine in radians. For example, `casinl(1
/// + I)`.
long double complex casinl(long double complex z);

/// **C99** Return the inverse hyperbolic sine on the principal branch. For
/// example, `casinhl(1 + I)`.
long double complex casinhl(long double complex z);

/// **C99** Return the principal inverse tangent in radians. For example,
/// `catanl(1 + I)`.
long double complex catanl(long double complex z);

/// **C99** Return the principal inverse hyperbolic tangent, with poles at −1
/// and 1. For example, `catanhl(1 + I)`.
long double complex catanhl(long double complex z);

/// **C99** Return the conjugate by reversing the sign of the imaginary
/// component. For example, `conjl(1 + I)`.
long double complex conjl(long double complex z);

/// **C99** Return the cosine of an angle in radians. For example, `ccosl(1 +
/// I)`.
long double complex ccosl(long double complex z);

/// **C99** Return the hyperbolic cosine. For example, `ccoshl(1 + I)`.
long double complex ccoshl(long double complex z);

/// **C99** Raise Euler's number to the supplied power. For example, `cexpl(1 +
/// I)`.
long double complex cexpl(long double complex z);

/// **C99** Extract the imaginary component as a real number. For example,
/// `cimagl(1 + I)`.
long double cimagl(long double complex z);

/// **C99** Return the principal natural logarithm. Zero is a pole. For example,
/// `clogl(1 + I)`.
long double complex clogl(long double complex z);

/// **C99** Raise the base to the given exponent on the principal branch. For
/// example, `cpowl(1 + I, 2)`.
long double complex cpowl(long double complex x, long double complex y);

/// **C99** Project onto the Riemann sphere. Infinite inputs map to positive
/// real infinity with signed imaginary zero. For example, `cprojl(1 + I)`.
long double complex cprojl(long double complex z);

/// **C99** Extract the real component without changing its precision. For
/// example, `creall(1 + I)`.
long double creall(long double complex z);

/// **C99** Return the sine of an angle in radians. For example, `csinl(1 + I)`.
long double complex csinl(long double complex z);

/// **C99** Return the hyperbolic sine. For example, `csinhl(1 + I)`.
long double complex csinhl(long double complex z);

/// **C99** Return the principal square root with nonnegative real part. For
/// example, `csqrtl(1 + I)`.
long double complex csqrtl(long double complex z);

/// **C99** Return the tangent of an angle in radians. For example, `ctanl(1 +
/// I)`.
long double complex ctanl(long double complex z);

/// **C99** Return the hyperbolic tangent. For example, `ctanhl(1 + I)`.
long double complex ctanhl(long double complex z);
