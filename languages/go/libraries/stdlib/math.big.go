// Package big implements arbitrary-precision arithmetic (big numbers).
package big // import "math/big"

// Accuracy describes the rounding error produced by the most recent operation that generated a [Float] value, relative to the exact value.
type Accuracy struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Accuracy) String() string

// A Word represents a single digit of a multi-precision unsigned integer.
type Word struct{}

// A nonzero finite Float represents a multi-precision floating point number
type Float struct{}

  // SetPrec sets z's precision to prec and returns the (possibly) rounded value of z. Rounding occurs according to z's rounding mode if the mantissa cannot be represented in prec bits without loss of precision. SetPrec(0) maps all finite values to ±0; infinite values remain unchanged. If prec > [MaxPrec], it is set to [MaxPrec].
  func (v Float) SetPrec(prec uint) *Float

  // SetMode sets z's rounding mode to mode and returns an exact z. z remains unchanged otherwise. z.SetMode(z.Mode()) is a cheap way to set z's accuracy to [Exact].
  func (v Float) SetMode(mode RoundingMode) *Float

  // Prec returns the mantissa precision of x in bits. The result may be 0 for |x| == 0 and |x| == Inf.
  func (v Float) Prec() uint

  // MinPrec returns the minimum precision required to represent x exactly (i.e., the smallest prec before x.SetPrec(prec) would start rounding x). The result is 0 for |x| == 0 and |x| == Inf.
  func (v Float) MinPrec() uint

  // Mode returns the rounding mode of x.
  func (v Float) Mode() RoundingMode

  // Acc returns the accuracy of x produced by the most recent operation, unless explicitly documented otherwise by that operation.
  func (v Float) Acc() Accuracy

  // Sign returns: - -1 if x < 0; - 0 if x is ±0; - +1 if x > 0.
  func (v Float) Sign() int

  // MantExp breaks x into its mantissa and exponent components and returns the exponent. If a non-nil mant argument is provided its value is set to the mantissa of x, with the same precision and rounding mode as x. The components satisfy x == mant × 2**exp, with 0.5 <= |mant| < 1.0. Calling MantExp with a nil argument is an efficient way to get the exponent of the receiver.
  func (v Float) MantExp(mant *Float) (exp int)

  // SetMantExp sets z to mant × 2**exp and returns z. The result z has the same precision and rounding mode as mant. SetMantExp is an inverse of [Float.MantExp] but does not require 0.5 <= |mant| < 1.0. Specifically, for a given x of type *[Float], SetMantExp relates to [Float.MantExp] as follows:
  func (v Float) SetMantExp(mant *Float, exp int) *Float

  // Signbit reports whether x is negative or negative zero.
  func (v Float) Signbit() bool

  // IsInf reports whether x is +Inf or -Inf.
  func (v Float) IsInf() bool

  // IsInt reports whether x is an integer. ±Inf values are not integers.
  func (v Float) IsInt() bool

  // SetUint64 sets z to the (possibly rounded) value of x and returns z. If z's precision is 0, it is changed to 64 (and rounding will have no effect).
  func (v Float) SetUint64(x uint64) *Float

  // SetInt64 sets z to the (possibly rounded) value of x and returns z. If z's precision is 0, it is changed to 64 (and rounding will have no effect).
  func (v Float) SetInt64(x int64) *Float

  // SetFloat64 sets z to the (possibly rounded) value of x and returns z. If z's precision is 0, it is changed to 53 (and rounding will have no effect). SetFloat64 panics with [ErrNaN] if x is a NaN.
  func (v Float) SetFloat64(x float64) *Float

  // SetInt sets z to the (possibly rounded) value of x and returns z. If z's precision is 0, it is changed to the larger of x.BitLen() or 64 (and rounding will have no effect).
  func (v Float) SetInt(x *Int) *Float

  // SetRat sets z to the (possibly rounded) value of x and returns z. If z's precision is 0, it is changed to the largest of a.BitLen(), b.BitLen(), or 64; with x = a/b.
  func (v Float) SetRat(x *Rat) *Float

  // SetInf sets z to the infinite Float -Inf if signbit is set, or +Inf if signbit is not set, and returns z. The precision of z is unchanged and the result is always [Exact].
  func (v Float) SetInf(signbit bool) *Float

  // Set sets z to the (possibly rounded) value of x and returns z. If z's precision is 0, it is changed to the precision of x before setting z (and rounding will have no effect). Rounding is performed according to z's precision and rounding mode; and z's accuracy reports the result error relative to the exact (not rounded) result.
  func (v Float) Set(x *Float) *Float

  // Copy sets z to x, with the same precision, rounding mode, and accuracy as x. Copy returns z. If x and z are identical, Copy is a no-op.
  func (v Float) Copy(x *Float) *Float

  // Uint64 returns the unsigned integer resulting from truncating x towards zero. If 0 <= x <= [math.MaxUint64], the result is [Exact] if x is an integer and [Below] otherwise. The result is (0, [Above]) for x < 0, and ([math.MaxUint64], [Below]) for x > [math.MaxUint64].
  func (v Float) Uint64() (uint64, Accuracy)

  // Int64 returns the integer resulting from truncating x towards zero. If [math.MinInt64] <= x <= [math.MaxInt64], the result is [Exact] if x is an integer, and [Above] (x < 0) or [Below] (x > 0) otherwise. The result is ([math.MinInt64], [Above]) for x < [math.MinInt64], and ([math.MaxInt64], [Below]) for x > [math.MaxInt64].
  func (v Float) Int64() (int64, Accuracy)

  // Float32 returns the float32 value nearest to x. If x is too small to be represented by a float32 (|x| < [math.SmallestNonzeroFloat32]), the result is (0, [Below]) or (-0, [Above]), respectively, depending on the sign of x. If x is too large to be represented by a float32 (|x| > [math.MaxFloat32]), the result is (+Inf, [Above]) or (-Inf, [Below]), depending on the sign of x.
  func (v Float) Float32() (float32, Accuracy)

  // Float64 returns the float64 value nearest to x. If x is too small to be represented by a float64 (|x| < [math.SmallestNonzeroFloat64]), the result is (0, [Below]) or (-0, [Above]), respectively, depending on the sign of x. If x is too large to be represented by a float64 (|x| > [math.MaxFloat64]), the result is (+Inf, [Above]) or (-Inf, [Below]), depending on the sign of x.
  func (v Float) Float64() (float64, Accuracy)

  // Int returns the result of truncating x towards zero; or nil if x is an infinity. The result is [Exact] if x.IsInt(); otherwise it is [Below] for x > 0, and [Above] for x < 0. If a non-nil *[Int] argument z is provided, [Int] stores the result in z instead of allocating a new [Int].
  func (v Float) Int(z *Int) (*Int, Accuracy)

  // Rat returns the rational number corresponding to x; or nil if x is an infinity. The result is [Exact] if x is not an Inf. If a non-nil *[Rat] argument z is provided, [Rat] stores the result in z instead of allocating a new [Rat].
  func (v Float) Rat(z *Rat) (*Rat, Accuracy)

  // Abs sets z to the (possibly rounded) value |x| (the absolute value of x) and returns z.
  func (v Float) Abs(x *Float) *Float

  // Neg sets z to the (possibly rounded) value of x with its sign negated, and returns z.
  func (v Float) Neg(x *Float) *Float

  // Add sets z to the rounded sum x+y and returns z. If z's precision is 0, it is changed to the larger of x's or y's precision before the operation. Rounding is performed according to z's precision and rounding mode; and z's accuracy reports the result error relative to the exact (not rounded) result. Add panics with [ErrNaN] if x and y are infinities with opposite signs. The value of z is undefined in that case.
  func (v Float) Add(x, y *Float) *Float

  // Sub sets z to the rounded difference x-y and returns z. Precision, rounding, and accuracy reporting are as for [Float.Add]. Sub panics with [ErrNaN] if x and y are infinities with equal signs. The value of z is undefined in that case.
  func (v Float) Sub(x, y *Float) *Float

  // Mul sets z to the rounded product x*y and returns z. Precision, rounding, and accuracy reporting are as for [Float.Add]. Mul panics with [ErrNaN] if one operand is zero and the other operand an infinity. The value of z is undefined in that case.
  func (v Float) Mul(x, y *Float) *Float

  // Quo sets z to the rounded quotient x/y and returns z. Precision, rounding, and accuracy reporting are as for [Float.Add]. Quo panics with [ErrNaN] if both operands are zero or infinities. The value of z is undefined in that case.
  func (v Float) Quo(x, y *Float) *Float

  // Cmp compares x and y and returns: - -1 if x < y; - 0 if x == y (incl. -0 == 0, -Inf == -Inf, and +Inf == +Inf); - +1 if x > y.
  func (v Float) Cmp(y *Float) int

  // SetString sets z to the value of s and returns z and a boolean indicating success. s must be a floating-point number of the same format as accepted by [Float.Parse], with base argument 0. The entire string (not just a prefix) must be valid for success. If the operation failed, the value of z is undefined but the returned value is nil.
  func (v Float) SetString(s string) (*Float, bool)

  // Parse parses s which must contain a text representation of a floating- point number with a mantissa in the given conversion base (the exponent is always a decimal number), or a string representing an infinite value.
  func (v Float) Parse(s string, base int) (f *Float, b int, err error)

  // Scan is a support routine for [fmt.Scanner]; it sets z to the value of the scanned number. It accepts formats whose verbs are supported by [fmt.Scan] for floating point values, which are: 'b' (binary), 'e', 'E', 'f', 'F', 'g' and 'G'. Scan doesn't handle ±Inf.
  func (v Float) Scan(s fmt.ScanState, ch rune) error

  // GobEncode implements the [encoding/gob.GobEncoder] interface. The [Float] value and all its attributes (precision, rounding mode, accuracy) are marshaled.
  func (v Float) GobEncode() ([]byte, error)

  // GobDecode implements the [encoding/gob.GobDecoder] interface. The result is rounded per the precision and rounding mode of z unless z's precision is 0, in which case z is set exactly to the decoded value.
  func (v Float) GobDecode(buf []byte) error

  // AppendText implements the [encoding.TextAppender] interface. Only the [Float] value is marshaled (in full precision), other attributes such as precision or accuracy are ignored.
  func (v Float) AppendText(b []byte) ([]byte, error)

  // MarshalText implements the [encoding.TextMarshaler] interface. Only the [Float] value is marshaled (in full precision), other attributes such as precision or accuracy are ignored.
  func (v Float) MarshalText() (text []byte, err error)

  // UnmarshalText implements the [encoding.TextUnmarshaler] interface. The result is rounded per the precision and rounding mode of z. If z's precision is 0, it is changed to 64 before rounding takes effect.
  func (v Float) UnmarshalText(text []byte) error

  // Text converts the floating-point number x to a string according to the given format and precision prec. The format is one of:
  func (v Float) Text(format byte, prec int) string

  // String formats x like x.Text('g', 10). (String must be called explicitly, [Float.Format] does not support %s verb.)
  func (v Float) String() string

  // Append appends to buf the string form of the floating-point number x, as generated by x.Text, and returns the extended buffer.
  func (v Float) Append(buf []byte, fmt byte, prec int) []byte

  // Format implements [fmt.Formatter]. It accepts all the regular formats for floating-point numbers ('b', 'e', 'E', 'f', 'F', 'g', 'G', 'x') as well as 'p' and 'v'. See (*Float).Text for the interpretation of 'p'. The 'v' format is handled like 'g'. Format also supports specification of the minimum precision in digits, the output field width, as well as the format flags '+' and ' ' for sign control, '0' for space or zero padding, and '-' for left or right justification. See the fmt package for details.
  func (v Float) Format(s fmt.State, format rune)

  // Sqrt sets z to the rounded square root of x, and returns it.
  func (v Float) Sqrt(x *Float) *Float

// An ErrNaN panic is raised by a [Float] operation that would lead to a NaN under IEEE 754 rules. An ErrNaN implements the error interface.
type ErrNaN struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ErrNaN) Error() string

// NewFloat allocates and returns a new [Float] set to x, with precision 53 and rounding mode [ToNearestEven]. NewFloat panics with [ErrNaN] if x is a NaN.
func NewFloat(x float64) *Float

// largest supported exponent
const MaxExp

// smallest supported exponent
const MinExp

// largest (theoretically) supported precision; likely memory-limited
const MaxPrec

// RoundingMode determines how a [Float] value is rounded to the desired precision. Rounding may change the [Float] value; the rounding error is described by the [Float]'s [Accuracy].
type RoundingMode struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v RoundingMode) String() string

// == IEEE 754-2008 roundTiesToEven
const ToNearestEven RoundingMode

// == IEEE 754-2008 roundTiesToAway
const ToNearestAway RoundingMode

// == IEEE 754-2008 roundTowardZero
const ToZero RoundingMode

// no IEEE 754-2008 equivalent
const AwayFromZero RoundingMode

// == IEEE 754-2008 roundTowardNegative
const ToNegativeInf RoundingMode

// == IEEE 754-2008 roundTowardPositive
const ToPositiveInf RoundingMode

// Constants describing the [Accuracy] of a [Float].
const Below Accuracy

// Constants describing the [Accuracy] of a [Float].
const Exact Accuracy

// Constants describing the [Accuracy] of a [Float].
const Above Accuracy

// ParseFloat is like f.Parse(s, base) with f set to the given precision and rounding mode.
func ParseFloat(s string, base int, prec uint, mode RoundingMode) (f *Float, b int, err error)

// An Int represents a signed multi-precision integer. The zero value for an Int represents the value 0.
type Int struct{}

  // Sign returns: - -1 if x < 0; - 0 if x == 0; - +1 if x > 0.
  func (v Int) Sign() int

  // SetInt64 sets z to x and returns z.
  func (v Int) SetInt64(x int64) *Int

  // SetUint64 sets z to x and returns z.
  func (v Int) SetUint64(x uint64) *Int

  // Set sets z to x and returns z.
  func (v Int) Set(x *Int) *Int

  // Bits provides raw (unchecked but fast) access to x by returning its absolute value as a little-endian [Word] slice. The result and x share the same underlying array. Bits is intended to support implementation of missing low-level [Int] functionality outside this package; it should be avoided otherwise.
  func (v Int) Bits() []Word

  // SetBits provides raw (unchecked but fast) access to z by setting its value to abs, interpreted as a little-endian [Word] slice, and returning z. The result and abs share the same underlying array. SetBits is intended to support implementation of missing low-level [Int] functionality outside this package; it should be avoided otherwise.
  func (v Int) SetBits(abs []Word) *Int

  // Abs sets z to |x| (the absolute value of x) and returns z.
  func (v Int) Abs(x *Int) *Int

  // Neg sets z to -x and returns z.
  func (v Int) Neg(x *Int) *Int

  // Add sets z to the sum x+y and returns z.
  func (v Int) Add(x, y *Int) *Int

  // Sub sets z to the difference x-y and returns z.
  func (v Int) Sub(x, y *Int) *Int

  // Mul sets z to the product x*y and returns z.
  func (v Int) Mul(x, y *Int) *Int

  // MulRange sets z to the product of all integers in the range [a, b] inclusively and returns z. If a > b (empty range), the result is 1.
  func (v Int) MulRange(a, b int64) *Int

  // Binomial sets z to the binomial coefficient C(n, k) and returns z.
  func (v Int) Binomial(n, k int64) *Int

  // Quo sets z to the quotient x/y for y != 0 and returns z. If y == 0, a division-by-zero run-time panic occurs. Quo implements truncated division (like Go); see [Int.QuoRem] for more details.
  func (v Int) Quo(x, y *Int) *Int

  // Rem sets z to the remainder x%y for y != 0 and returns z. If y == 0, a division-by-zero run-time panic occurs. Rem implements truncated modulus (like Go); see [Int.QuoRem] for more details.
  func (v Int) Rem(x, y *Int) *Int

  // QuoRem sets z to the quotient x/y and r to the remainder x%y and returns the pair (z, r) for y != 0. If y == 0, a division-by-zero run-time panic occurs.
  func (v Int) QuoRem(x, y, r *Int) (*Int, *Int)

  // Div sets z to the quotient x/y for y != 0 and returns z. If y == 0, a division-by-zero run-time panic occurs. Div implements Euclidean division (unlike Go); see [Int.DivMod] for more details.
  func (v Int) Div(x, y *Int) *Int

  // Mod sets z to the modulus x%y for y != 0 and returns z. If y == 0, a division-by-zero run-time panic occurs. Mod implements Euclidean modulus (unlike Go); see [Int.DivMod] for more details.
  func (v Int) Mod(x, y *Int) *Int

  // DivMod sets z to the quotient x div y and m to the modulus x mod y and returns the pair (z, m) for y != 0. If y == 0, a division-by-zero run-time panic occurs.
  func (v Int) DivMod(x, y, m *Int) (*Int, *Int)

  // Divide computes the integer quotient q and remainder r such that
  func (v Int) Divide(x, y, r *Int, mode RoundingMode) (*Int, *Int)

  // Cmp compares x and y and returns: - -1 if x < y; - 0 if x == y; - +1 if x > y.
  func (v Int) Cmp(y *Int) (r int)

  // CmpAbs compares the absolute values of x and y and returns: - -1 if |x| < |y|; - 0 if |x| == |y|; - +1 if |x| > |y|.
  func (v Int) CmpAbs(y *Int) int

  // Int64 returns the int64 representation of x. If x cannot be represented in an int64, the result is undefined.
  func (v Int) Int64() int64

  // Uint64 returns the uint64 representation of x. If x cannot be represented in a uint64, the result is undefined.
  func (v Int) Uint64() uint64

  // IsInt64 reports whether x can be represented as an int64.
  func (v Int) IsInt64() bool

  // IsUint64 reports whether x can be represented as a uint64.
  func (v Int) IsUint64() bool

  // Float64 returns the float64 value nearest x, and an indication of any rounding that occurred.
  func (v Int) Float64() (float64, Accuracy)

  // SetString sets z to the value of s, interpreted in the given base, and returns z and a boolean indicating success. The entire string (not just a prefix) must be valid for success. If SetString fails, the value of z is undefined but the returned value is nil.
  func (v Int) SetString(s string, base int) (*Int, bool)

  // SetBytes interprets buf as the bytes of a big-endian unsigned integer, sets z to that value, and returns z.
  func (v Int) SetBytes(buf []byte) *Int

  // Bytes returns the absolute value of x as a big-endian byte slice.
  func (v Int) Bytes() []byte

  // FillBytes sets buf to the absolute value of x, storing it as a zero-extended big-endian byte slice, and returns buf.
  func (v Int) FillBytes(buf []byte) []byte

  // BitLen returns the length of the absolute value of x in bits. The bit length of 0 is 0.
  func (v Int) BitLen() int

  // TrailingZeroBits returns the number of consecutive least significant zero bits of |x|.
  func (v Int) TrailingZeroBits() uint

  // Exp sets z = x**y mod |m| (i.e. the sign of m is ignored), and returns z. If m == nil or m == 0, z = x**y unless y <= 0 then z = 1. If m != 0, y < 0, and x and m are not relatively prime, z is unchanged and nil is returned.
  func (v Int) Exp(x, y, m *Int) *Int

  // GCD sets z to the greatest common divisor of a and b and returns z. If x or y are not nil, GCD sets their value such that z = a*x + b*y.
  func (v Int) GCD(x, y, a, b *Int) *Int

  // Rand sets z to a pseudo-random number in [0, n) and returns z.
  func (v Int) Rand(rnd *rand.Rand, n *Int) *Int

  // ModInverse sets z to the multiplicative inverse of g in the ring ℤ/nℤ and returns z. If g and n are not relatively prime, g has no multiplicative inverse in the ring ℤ/nℤ. In this case, z is unchanged and the return value is nil. If n == 0, a division-by-zero run-time panic occurs.
  func (v Int) ModInverse(g, n *Int) *Int

  // ModSqrt sets z to a square root of x mod p if such a square root exists, and returns z. The modulus p must be an odd prime. If x is not a square mod p, ModSqrt leaves z unchanged and returns nil. This function panics if p is not an odd integer, its behavior is undefined if p is odd but not prime.
  func (v Int) ModSqrt(x, p *Int) *Int

  // Lsh sets z = x << n and returns z.
  func (v Int) Lsh(x *Int, n uint) *Int

  // Rsh sets z = x >> n and returns z.
  func (v Int) Rsh(x *Int, n uint) *Int

  // Bit returns the value of the i'th bit of x. That is, it returns (x>>i)&1. The bit index i must be >= 0.
  func (v Int) Bit(i int) uint

  // SetBit sets z to x, with x's i'th bit set to b (0 or 1). That is, - if b is 1, SetBit sets z = x | (1 << i); - if b is 0, SetBit sets z = x &^ (1 << i); - if b is not 0 or 1, SetBit will panic.
  func (v Int) SetBit(x *Int, i int, b uint) *Int

  // And sets z = x & y and returns z.
  func (v Int) And(x, y *Int) *Int

  // AndNot sets z = x &^ y and returns z.
  func (v Int) AndNot(x, y *Int) *Int

  // Or sets z = x | y and returns z.
  func (v Int) Or(x, y *Int) *Int

  // Xor sets z = x ^ y and returns z.
  func (v Int) Xor(x, y *Int) *Int

  // Not sets z = ^x and returns z.
  func (v Int) Not(x *Int) *Int

  // Sqrt sets z to ⌊√x⌋, the largest integer such that z² ≤ x, and returns z. It panics if x is negative.
  func (v Int) Sqrt(x *Int) *Int

  // Text returns the string representation of x in the given base. Base must be between 2 and 62, inclusive. The result uses the lower-case letters 'a' to 'z' for digit values 10 to 35, and the upper-case letters 'A' to 'Z' for digit values 36 to 61. No prefix (such as "0x") is added to the string. If x is a nil pointer it returns "<nil>".
  func (v Int) Text(base int) string

  // Append appends the string representation of x, as generated by x.Text(base), to buf and returns the extended buffer.
  func (v Int) Append(buf []byte, base int) []byte

  // String returns the decimal representation of x as generated by x.Text(10).
  func (v Int) String() string

  // Format implements [fmt.Formatter]. It accepts the formats 'b' (binary), 'o' (octal with 0 prefix), 'O' (octal with 0o prefix), 'd' (decimal), 'x' (lowercase hexadecimal), and 'X' (uppercase hexadecimal). Also supported are the full suite of package fmt's format flags for integral types, including '+' and ' ' for sign control, '#' for leading zero in octal and for hexadecimal, a leading "0x" or "0X" for "%#x" and "%#X" respectively, specification of minimum digits precision, output field width, space or zero padding, and '-' for left or right justification.
  func (v Int) Format(s fmt.State, ch rune)

  // Scan is a support routine for [fmt.Scanner]; it sets z to the value of the scanned number. It accepts the formats 'b' (binary), 'o' (octal), 'd' (decimal), 'x' (lowercase hexadecimal), and 'X' (uppercase hexadecimal).
  func (v Int) Scan(s fmt.ScanState, ch rune) error

  // GobEncode implements the [encoding/gob.GobEncoder] interface.
  func (v Int) GobEncode() ([]byte, error)

  // GobDecode implements the [encoding/gob.GobDecoder] interface.
  func (v Int) GobDecode(buf []byte) error

  // AppendText implements the [encoding.TextAppender] interface.
  func (v Int) AppendText(b []byte) (text []byte, err error)

  // MarshalText implements the [encoding.TextMarshaler] interface.
  func (v Int) MarshalText() (text []byte, err error)

  // UnmarshalText implements the [encoding.TextUnmarshaler] interface.
  func (v Int) UnmarshalText(text []byte) error

  // MarshalJSON implements the [encoding/json.Marshaler] interface.
  func (v Int) MarshalJSON() ([]byte, error)

  // UnmarshalJSON implements the [encoding/json.Unmarshaler] interface.
  func (v Int) UnmarshalJSON(text []byte) error

  // ProbablyPrime reports whether x is probably prime, applying the Miller-Rabin test with n pseudorandomly chosen bases as well as a Baillie-PSW test.
  func (v Int) ProbablyPrime(n int) bool

// NewInt allocates and returns a new [Int] set to x.
func NewInt(x int64) *Int

// T-division (same as Go division)
const Trunc

// F-division
const Floor

// R-division
const Round

// C-division
const Ceil

// Jacobi returns the Jacobi symbol (x/y), either +1, -1, or 0. The y argument must be an odd integer.
func Jacobi(x, y *Int) int

// MaxBase is the largest number base accepted for string conversions.
const MaxBase

// A Rat represents a quotient a/b of arbitrary precision. The zero value for a Rat represents the value 0.
type Rat struct{}

  // SetFloat64 sets z to exactly f and returns z. If f is not finite, SetFloat returns nil.
  func (v Rat) SetFloat64(f float64) *Rat

  // Float32 returns the nearest float32 value for x and a bool indicating whether f represents x exactly. If the magnitude of x is too large to be represented by a float32, f is an infinity and exact is false. The sign of f always matches the sign of x, even if f == 0.
  func (v Rat) Float32() (f float32, exact bool)

  // Float64 returns the nearest float64 value for x and a bool indicating whether f represents x exactly. If the magnitude of x is too large to be represented by a float64, f is an infinity and exact is false. The sign of f always matches the sign of x, even if f == 0.
  func (v Rat) Float64() (f float64, exact bool)

  // SetFrac sets z to a/b and returns z. If b == 0, SetFrac panics.
  func (v Rat) SetFrac(a, b *Int) *Rat

  // SetFrac64 sets z to a/b and returns z. If b == 0, SetFrac64 panics.
  func (v Rat) SetFrac64(a, b int64) *Rat

  // SetInt sets z to x (by making a copy of x) and returns z.
  func (v Rat) SetInt(x *Int) *Rat

  // SetInt64 sets z to x and returns z.
  func (v Rat) SetInt64(x int64) *Rat

  // SetUint64 sets z to x and returns z.
  func (v Rat) SetUint64(x uint64) *Rat

  // Set sets z to x (by making a copy of x) and returns z.
  func (v Rat) Set(x *Rat) *Rat

  // Abs sets z to |x| (the absolute value of x) and returns z.
  func (v Rat) Abs(x *Rat) *Rat

  // Neg sets z to -x and returns z.
  func (v Rat) Neg(x *Rat) *Rat

  // Inv sets z to 1/x and returns z. If x == 0, Inv panics.
  func (v Rat) Inv(x *Rat) *Rat

  // Sign returns: - -1 if x < 0; - 0 if x == 0; - +1 if x > 0.
  func (v Rat) Sign() int

  // IsInt reports whether the denominator of x is 1.
  func (v Rat) IsInt() bool

  // Num returns the numerator of x; it may be <= 0. The result is a reference to x's numerator; it may change if a new value is assigned to x, and vice versa. The sign of the numerator corresponds to the sign of x.
  func (v Rat) Num() *Int

  // Denom returns the denominator of x; it is always > 0. The result is a reference to x's denominator, unless x is an uninitialized (zero value) [Rat], in which case the result is a new [Int] of value 1. (To initialize x, any operation that sets x will do, including x.Set(x).) If the result is a reference to x's denominator it may change if a new value is assigned to x, and vice versa.
  func (v Rat) Denom() *Int

  // Cmp compares x and y and returns: - -1 if x < y; - 0 if x == y; - +1 if x > y.
  func (v Rat) Cmp(y *Rat) int

  // Add sets z to the sum x+y and returns z.
  func (v Rat) Add(x, y *Rat) *Rat

  // Sub sets z to the difference x-y and returns z.
  func (v Rat) Sub(x, y *Rat) *Rat

  // Mul sets z to the product x*y and returns z.
  func (v Rat) Mul(x, y *Rat) *Rat

  // Quo sets z to the quotient x/y and returns z. If y == 0, Quo panics.
  func (v Rat) Quo(x, y *Rat) *Rat

  // Scan is a support routine for fmt.Scanner. It accepts the formats 'e', 'E', 'f', 'F', 'g', 'G', and 'v'. All formats are equivalent.
  func (v Rat) Scan(s fmt.ScanState, ch rune) error

  // SetString sets z to the value of s and returns z and a boolean indicating success. s can be given as a (possibly signed) fraction "a/b", or as a floating-point number optionally followed by an exponent. If a fraction is provided, both the dividend and the divisor may be a decimal integer or independently use a prefix of “0b”, “0” or “0o”, or “0x” (or their upper-case variants) to denote a binary, octal, or hexadecimal integer, respectively. The divisor may not be signed. If a floating-point number is provided, it may be in decimal form or use any of the same prefixes as above but for “0” to denote a non-decimal mantissa. A leading “0” is considered a decimal leading 0; it does not indicate octal representation in this case. An optional base-10 “e” or base-2 “p” (or their upper-case variants) exponent may be provided as well, except for hexadecimal floats which only accept an (optional) “p” exponent (because an “e” or “E” cannot be distinguished from a mantissa digit). If the exponent's absolute value is too large, the operation may fail. The entire string, not just a prefix, must be valid for success. If the operation failed, the value of z is undefined but the returned value is nil.
  func (v Rat) SetString(s string) (*Rat, bool)

  // String returns a string representation of x in the form "a/b" (even if b == 1).
  func (v Rat) String() string

  // RatString returns a string representation of x in the form "a/b" if b != 1, and in the form "a" if b == 1.
  func (v Rat) RatString() string

  // FloatString returns a string representation of x in decimal form with prec digits of precision after the radix point. The last digit is rounded to nearest, with halves rounded away from zero.
  func (v Rat) FloatString(prec int) string

  // FloatPrec returns the number n of non-repeating digits immediately following the decimal point of the decimal representation of x. The boolean result indicates whether a decimal representation of x with that many fractional digits is exact or rounded.
  func (v Rat) FloatPrec() (n int, exact bool)

  // GobEncode implements the [encoding/gob.GobEncoder] interface.
  func (v Rat) GobEncode() ([]byte, error)

  // GobDecode implements the [encoding/gob.GobDecoder] interface.
  func (v Rat) GobDecode(buf []byte) error

  // AppendText implements the [encoding.TextAppender] interface.
  func (v Rat) AppendText(b []byte) ([]byte, error)

  // MarshalText implements the [encoding.TextMarshaler] interface.
  func (v Rat) MarshalText() (text []byte, err error)

  // UnmarshalText implements the [encoding.TextUnmarshaler] interface.
  func (v Rat) UnmarshalText(text []byte) error

// NewRat creates a new [Rat] with numerator a and denominator b.
func NewRat(a, b int64) *Rat
