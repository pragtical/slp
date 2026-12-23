// Package math provides basic constants and mathematical functions.
package math // import "math"

// Abs returns the absolute value of x.
func Abs(x float64) float64

// Acosh returns the inverse hyperbolic cosine of x.
func Acosh(x float64) float64

// Asin returns the arcsine, in radians, of x.
func Asin(x float64) float64

// Acos returns the arccosine, in radians, of x.
func Acos(x float64) float64

// Asinh returns the inverse hyperbolic sine of x.
func Asinh(x float64) float64

// Atan returns the arctangent, in radians, of x.
func Atan(x float64) float64

// Atan2 returns the arc tangent of y/x, using the signs of the two to determine the quadrant of the return value.
func Atan2(y, x float64) float64

// Atanh returns the inverse hyperbolic tangent of x.
func Atanh(x float64) float64

// Inf returns positive infinity if sign >= 0, negative infinity if sign < 0.
func Inf(sign int) float64

// NaN returns an IEEE 754 “not-a-number” value.
func NaN() float64

// IsNaN reports whether f is an IEEE 754 “not-a-number” value.
func IsNaN(f float64) (is bool)

// IsInf reports whether f is an infinity, according to sign. If sign > 0, IsInf reports whether f is positive infinity. If sign < 0, IsInf reports whether f is negative infinity. If sign == 0, IsInf reports whether f is either infinity.
func IsInf(f float64, sign int) bool

// Cbrt returns the cube root of x.
func Cbrt(x float64) float64

// https://oeis.org/A001113
const E

// https://oeis.org/A000796
const Pi

// https://oeis.org/A001622
const Phi

// https://oeis.org/A002193
const Sqrt2

// https://oeis.org/A019774
const SqrtE

// https://oeis.org/A002161
const SqrtPi

// https://oeis.org/A139339
const SqrtPhi

// https://oeis.org/A002162
const Ln2

// Mathematical constants.
const Log2E

// https://oeis.org/A002392
const Ln10

// Mathematical constants.
const Log10E

// 3.40282346638528859811704183484516925440e+38
const MaxFloat32

// 1.401298464324817070923729583289916131280e-45
const SmallestNonzeroFloat32

// 1.79769313486231570814527423731704356798070e+308
const MaxFloat64

// 4.9406564584124654417656879286822137236505980e-324
const SmallestNonzeroFloat64

// MaxInt32 or MaxInt64 depending on intSize.
const MaxInt

// MinInt32 or MinInt64 depending on intSize.
const MinInt

// 127
const MaxInt8

// -128
const MinInt8

// 32767
const MaxInt16

// -32768
const MinInt16

// 2147483647
const MaxInt32

// -2147483648
const MinInt32

// 9223372036854775807
const MaxInt64

// -9223372036854775808
const MinInt64

// MaxUint32 or MaxUint64 depending on intSize.
const MaxUint

// 255
const MaxUint8

// 65535
const MaxUint16

// 4294967295
const MaxUint32

// 18446744073709551615
const MaxUint64

// Copysign returns a value with the magnitude of f and the sign of sign.
func Copysign(f, sign float64) float64

// Dim returns the maximum of x-y or 0.
func Dim(x, y float64) float64

// Max returns the larger of x or y.
func Max(x, y float64) float64

// Min returns the smaller of x or y.
func Min(x, y float64) float64

// Erf returns the error function of x.
func Erf(x float64) float64

// Erfc returns the complementary error function of x.
func Erfc(x float64) float64

// Erfinv returns the inverse error function of x.
func Erfinv(x float64) float64

// Erfcinv returns the inverse of [Erfc](x).
func Erfcinv(x float64) float64

// Exp returns e**x, the base-e exponential of x.
func Exp(x float64) float64

// Exp2 returns 2**x, the base-2 exponential of x.
func Exp2(x float64) float64

// Expm1 returns e**x - 1, the base-e exponential of x minus 1. It is more accurate than [Exp](x) - 1 when x is near zero.
func Expm1(x float64) float64

// Floor returns the greatest integer value less than or equal to x.
func Floor(x float64) float64

// Ceil returns the least integer value greater than or equal to x.
func Ceil(x float64) float64

// Trunc returns the integer value of x.
func Trunc(x float64) float64

// Round returns the nearest integer, rounding half away from zero.
func Round(x float64) float64

// RoundToEven returns the nearest integer, rounding ties to even.
func RoundToEven(x float64) float64

// FMA returns x * y + z, computed with only one rounding. (That is, FMA returns the fused multiply-add of x, y, and z.)
func FMA(x, y, z float64) float64

// Frexp breaks f into a normalized fraction and an integral power of two. It returns frac and exp satisfying f == frac × 2**exp, with the absolute value of frac in the interval [½, 1).
func Frexp(f float64) (frac float64, exp int)

// Gamma returns the Gamma function of x.
func Gamma(x float64) float64

// Hypot returns [Sqrt](p*p + q*q), taking care to avoid unnecessary overflow and underflow.
func Hypot(p, q float64) float64

// J0 returns the order-zero Bessel function of the first kind.
func J0(x float64) float64

// Y0 returns the order-zero Bessel function of the second kind.
func Y0(x float64) float64

// J1 returns the order-one Bessel function of the first kind.
func J1(x float64) float64

// Y1 returns the order-one Bessel function of the second kind.
func Y1(x float64) float64

// Jn returns the order-n Bessel function of the first kind.
func Jn(n int, x float64) float64

// Yn returns the order-n Bessel function of the second kind.
func Yn(n int, x float64) float64

// Ldexp is the inverse of [Frexp]. It returns frac × 2**exp.
func Ldexp(frac float64, exp int) float64

// Lgamma returns the natural logarithm and sign (-1 or +1) of [Gamma](x).
func Lgamma(x float64) (lgamma float64, sign int)

// Log returns the natural logarithm of x.
func Log(x float64) float64

// Log10 returns the decimal logarithm of x. The special cases are the same as for [Log].
func Log10(x float64) float64

// Log2 returns the binary logarithm of x. The special cases are the same as for [Log].
func Log2(x float64) float64

// Log1p returns the natural logarithm of 1 plus its argument x. It is more accurate than [Log](1 + x) when x is near zero.
func Log1p(x float64) float64

// Logb returns the binary exponent of x.
func Logb(x float64) float64

// Ilogb returns the binary exponent of x as an integer.
func Ilogb(x float64) int

// Mod returns the floating-point remainder of x/y. The magnitude of the result is less than y and its sign agrees with that of x.
func Mod(x, y float64) float64

// Modf returns integer and fractional floating-point numbers that sum to f. Both values have the same sign as f.
func Modf(f float64) (integer float64, fractional float64)

// Nextafter32 returns the next representable float32 value after x towards y.
func Nextafter32(x, y float32) (r float32)

// Nextafter returns the next representable float64 value after x towards y.
func Nextafter(x, y float64) (r float64)

// Pow returns x**y, the base-x exponential of y.
func Pow(x, y float64) float64

// Pow10 returns 10**n, the base-10 exponential of n.
func Pow10(n int) float64

// Remainder returns the IEEE 754 floating-point remainder of x/y.
func Remainder(x, y float64) float64

// Signbit reports whether x is negative or negative zero.
func Signbit(x float64) bool

// Cos returns the cosine of the radian argument x.
func Cos(x float64) float64

// Sin returns the sine of the radian argument x.
func Sin(x float64) float64

// Sincos returns Sin(x), Cos(x).
func Sincos(x float64) (sin, cos float64)

// Sinh returns the hyperbolic sine of x.
func Sinh(x float64) float64

// Cosh returns the hyperbolic cosine of x.
func Cosh(x float64) float64

// Sqrt returns the square root of x.
func Sqrt(x float64) float64

// Tan returns the tangent of the radian argument x.
func Tan(x float64) float64

// Tanh returns the hyperbolic tangent of x.
func Tanh(x float64) float64

// Float32bits returns the IEEE 754 binary representation of f, with the sign bit of f and the result in the same bit position. Float32bits(Float32frombits(x)) == x.
func Float32bits(f float32) uint32

// Float32frombits returns the floating-point number corresponding to the IEEE 754 binary representation b, with the sign bit of b and the result in the same bit position. Float32frombits(Float32bits(x)) == x.
func Float32frombits(b uint32) float32

// Float64bits returns the IEEE 754 binary representation of f, with the sign bit of f and the result in the same bit position, and Float64bits(Float64frombits(x)) == x.
func Float64bits(f float64) uint64

// Float64frombits returns the floating-point number corresponding to the IEEE 754 binary representation b, with the sign bit of b and the result in the same bit position. Float64frombits(Float64bits(x)) == x.
func Float64frombits(b uint64) float64
