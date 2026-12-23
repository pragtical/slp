const std = @import("std");

/// Numeric algorithms, limits and constants. Use checked operations such as `std.math.add` to handle overflow explicitly.
pub const math = struct {

  /// Euler's number (e)
  pub const e = 2.71828182845904523536028747135266249775724709369995;

  /// Archimedes' constant (π)
  pub const pi = 3.14159265358979323846264338327950288419716939937510;

  /// Phi or Golden ratio constant (Φ) = (1 + sqrt(5))/2
  pub const phi = 1.6180339887498948482045868343656381177203091798057628621;

  /// Circle constant (τ)
  pub const tau = 2 * pi;

  /// log2(e)
  pub const log2e = 1.442695040888963407359924681001892137;

  /// log10(e)
  pub const log10e = 0.434294481903251827651128918916605082;

  /// ln(2)
  pub const ln2 = 0.693147180559945309417232121458176568;

  /// ln(10)
  pub const ln10 = 2.302585092994045684017991454684364208;

  /// 2/sqrt(π)
  pub const two_sqrtpi = 1.128379167095512573896158903121545172;

  /// sqrt(2)
  pub const sqrt2 = 1.414213562373095048801688724209698079;

  /// 1/sqrt(2)
  pub const sqrt1_2 = 0.707106781186547524400844362104849039;

  /// pi/180.0
  pub const rad_per_deg = 0.0174532925199432957692369076848861271344287188854172545609719144;

  /// 180.0/pi
  pub const deg_per_rad = 57.295779513082320876798154814105170332405472466564321549160243861;

  /// Use `std.math.Sign` from `std.math`. Defined as `enum(u1) { positive, negative }`.
  pub const Sign = enum(u1) { positive, negative };

  /// Use `std.math.FloatRepr` from `std.math`. Defined as `float.FloatRepr`.
  pub const FloatRepr = float.FloatRepr;

  /// Use `std.math.floatExponentBits` from `std.math`. Defined as `float.floatExponentBits`.
  pub const floatExponentBits = float.floatExponentBits;

  /// Use `std.math.floatMantissaBits` from `std.math`. Defined as `float.floatMantissaBits`.
  pub const floatMantissaBits = float.floatMantissaBits;

  /// Use `std.math.floatFractionalBits` from `std.math`. Defined as `float.floatFractionalBits`.
  pub const floatFractionalBits = float.floatFractionalBits;

  /// Use `std.math.floatExponentMin` from `std.math`. Defined as `float.floatExponentMin`.
  pub const floatExponentMin = float.floatExponentMin;

  /// Use `std.math.floatExponentMax` from `std.math`. Defined as `float.floatExponentMax`.
  pub const floatExponentMax = float.floatExponentMax;

  /// Use `std.math.floatTrueMin` from `std.math`. Defined as `float.floatTrueMin`.
  pub const floatTrueMin = float.floatTrueMin;

  /// Use `std.math.floatMin` from `std.math`. Defined as `float.floatMin`.
  pub const floatMin = float.floatMin;

  /// Use `std.math.floatMax` from `std.math`. Defined as `float.floatMax`.
  pub const floatMax = float.floatMax;

  /// Use `std.math.floatEps` from `std.math`. Defined as `float.floatEps`.
  pub const floatEps = float.floatEps;

  /// Use `std.math.floatEpsAt` from `std.math`. Defined as `float.floatEpsAt`.
  pub const floatEpsAt = float.floatEpsAt;

  /// Use `std.math.inf` from `std.math`. Defined as `float.inf`.
  pub const inf = float.inf;

  /// Use `std.math.long_double` from `std.math`. Defined as `float.long_double`.
  pub const long_double = float.long_double;

  /// Use `std.math.nan` from `std.math`. Defined as `float.nan`.
  pub const nan = float.nan;

  /// Use `std.math.snan` from `std.math`. Defined as `float.snan`.
  pub const snan = float.snan;

  /// Performs an approximate comparison of two floating point values `x` and `y`.
  /// Returns true if the absolute difference between them is less or equal than
  /// the specified tolerance.
  ///
  /// The `tolerance` parameter is the absolute tolerance used when determining if
  /// the two numbers are close enough; a good value for this parameter is a small
  /// multiple of `floatEps(T)`.
  ///
  /// Note that this function is recommended for comparing small numbers
  /// around zero; using `approxEqRel` is suggested otherwise.
  ///
  /// NaN values are never considered equal to any value.
  pub fn approxEqAbs(comptime T: type, x: T, y: T, tolerance: T) bool { unreachable; }

  /// Performs an approximate comparison of two floating point values `x` and `y`.
  /// Returns true if the absolute difference between them is less or equal than
  /// `max(|x|, |y|) * tolerance`, where `tolerance` is a positive number greater
  /// than zero.
  ///
  /// The `tolerance` parameter is the relative tolerance used when determining if
  /// the two numbers are close enough; a good value for this parameter is usually
  /// `sqrt(floatEps(T))`, meaning that the two numbers are considered equal if at
  /// least half of the digits are equal.
  ///
  /// Note that for comparisons of small numbers around zero this function won't
  /// give meaningful results, use `approxEqAbs` instead.
  ///
  /// NaN values are never considered equal to any value.
  pub fn approxEqRel(comptime T: type, x: T, y: T, tolerance: T) bool { unreachable; }

  /// Hook for the invalid floating-point operation exception. The implementation in this SDK is empty.
  pub fn raiseInvalid() void { unreachable; }

  /// Hook for a floating-point result too small to represent normally. This SDK leaves the hook empty.
  pub fn raiseUnderflow() void { unreachable; }

  /// Hook for a floating-point result outside the finite range. This SDK leaves the hook empty.
  pub fn raiseOverflow() void { unreachable; }

  /// Hook for the floating-point inexact exception. This SDK does not raise a hardware exception here.
  pub fn raiseInexact() void { unreachable; }

  /// Hook for the floating-point divide-by-zero exception. The current implementation has no effect.
  pub fn raiseDivByZero() void { unreachable; }

  /// Use `std.math.isNan` from `std.math`. Defined as `@import("math/isnan.zig").isNan`.
  pub const isNan = @import("math/isnan.zig").isNan;

  /// Use `std.math.isSignalNan` from `std.math`. Defined as `@import("math/isnan.zig").isSignalNan`.
  pub const isSignalNan = @import("math/isnan.zig").isSignalNan;

  /// Use `std.math.frexp` from `std.math`. Defined as `@import("math/frexp.zig").frexp`.
  pub const frexp = @import("math/frexp.zig").frexp;

  /// Use `std.math.Frexp` from `std.math`. Defined as `@import("math/frexp.zig").Frexp`.
  pub const Frexp = @import("math/frexp.zig").Frexp;

  /// Use `std.math.modf` from `std.math`. Defined as `@import("math/modf.zig").modf`.
  pub const modf = @import("math/modf.zig").modf;

  /// Use `std.math.Modf` from `std.math`. Defined as `@import("math/modf.zig").Modf`.
  pub const Modf = @import("math/modf.zig").Modf;

  /// Use `std.math.copysign` from `std.math`. Defined as `@import("math/copysign.zig").copysign`.
  pub const copysign = @import("math/copysign.zig").copysign;

  /// Use `std.math.isFinite` from `std.math`. Defined as `@import("math/isfinite.zig").isFinite`.
  pub const isFinite = @import("math/isfinite.zig").isFinite;

  /// Use `std.math.isInf` from `std.math`. Defined as `@import("math/isinf.zig").isInf`.
  pub const isInf = @import("math/isinf.zig").isInf;

  /// Use `std.math.isPositiveInf` from `std.math`. Defined as `@import("math/isinf.zig").isPositiveInf`.
  pub const isPositiveInf = @import("math/isinf.zig").isPositiveInf;

  /// Use `std.math.isNegativeInf` from `std.math`. Defined as `@import("math/isinf.zig").isNegativeInf`.
  pub const isNegativeInf = @import("math/isinf.zig").isNegativeInf;

  /// Use `std.math.isPositiveZero` from `std.math`. Defined as `@import("math/iszero.zig").isPositiveZero`.
  pub const isPositiveZero = @import("math/iszero.zig").isPositiveZero;

  /// Use `std.math.isNegativeZero` from `std.math`. Defined as `@import("math/iszero.zig").isNegativeZero`.
  pub const isNegativeZero = @import("math/iszero.zig").isNegativeZero;

  /// Use `std.math.isNormal` from `std.math`. Defined as `@import("math/isnormal.zig").isNormal`.
  pub const isNormal = @import("math/isnormal.zig").isNormal;

  /// Use `std.math.nextAfter` from `std.math`. Defined as `@import("math/nextafter.zig").nextAfter`.
  pub const nextAfter = @import("math/nextafter.zig").nextAfter;

  /// Use `std.math.signbit` from `std.math`. Defined as `@import("math/signbit.zig").signbit`.
  pub const signbit = @import("math/signbit.zig").signbit;

  /// Use `std.math.scalbn` from `std.math`. Defined as `@import("math/scalbn.zig").scalbn`.
  pub const scalbn = @import("math/scalbn.zig").scalbn;

  /// Use `std.math.ldexp` from `std.math`. Defined as `@import("math/ldexp.zig").ldexp`.
  pub const ldexp = @import("math/ldexp.zig").ldexp;

  /// Use `std.math.pow` from `std.math`. Defined as `@import("math/pow.zig").pow`.
  pub const pow = @import("math/pow.zig").pow;

  /// Use `std.math.powi` from `std.math`. Defined as `@import("math/powi.zig").powi`.
  pub const powi = @import("math/powi.zig").powi;

  /// Use `std.math.sqrt` from `std.math`. Defined as `@import("math/sqrt.zig").sqrt`.
  pub const sqrt = @import("math/sqrt.zig").sqrt;

  /// Use `std.math.cbrt` from `std.math`. Defined as `@import("math/cbrt.zig").cbrt`.
  pub const cbrt = @import("math/cbrt.zig").cbrt;

  /// Use `std.math.acos` from `std.math`. Defined as `@import("math/acos.zig").acos`.
  pub const acos = @import("math/acos.zig").acos;

  /// Use `std.math.asin` from `std.math`. Defined as `@import("math/asin.zig").asin`.
  pub const asin = @import("math/asin.zig").asin;

  /// Use `std.math.atan` from `std.math`. Defined as `@import("math/atan.zig").atan`.
  pub const atan = @import("math/atan.zig").atan;

  /// Use `std.math.atan2` from `std.math`. Defined as `@import("math/atan2.zig").atan2`.
  pub const atan2 = @import("math/atan2.zig").atan2;

  /// Use `std.math.hypot` from `std.math`. Defined as `@import("math/hypot.zig").hypot`.
  pub const hypot = @import("math/hypot.zig").hypot;

  /// Use `std.math.expm1` from `std.math`. Defined as `@import("math/expm1.zig").expm1`.
  pub const expm1 = @import("math/expm1.zig").expm1;

  /// Use `std.math.ilogb` from `std.math`. Defined as `@import("math/ilogb.zig").ilogb`.
  pub const ilogb = @import("math/ilogb.zig").ilogb;

  /// Use `std.math.log` from `std.math`. Defined as `@import("math/log.zig").log`.
  pub const log = @import("math/log.zig").log;

  /// Use `std.math.log2` from `std.math`. Defined as `@import("math/log2.zig").log2`.
  pub const log2 = @import("math/log2.zig").log2;

  /// Use `std.math.log10` from `std.math`. Defined as `@import("math/log10.zig").log10`.
  pub const log10 = @import("math/log10.zig").log10;

  /// Use `std.math.log10_int` from `std.math`. Defined as `@import("math/log10.zig").log10_int`.
  pub const log10_int = @import("math/log10.zig").log10_int;

  /// Use `std.math.log_int` from `std.math`. Defined as `@import("math/log_int.zig").log_int`.
  pub const log_int = @import("math/log_int.zig").log_int;

  /// Use `std.math.log1p` from `std.math`. Defined as `@import("math/log1p.zig").log1p`.
  pub const log1p = @import("math/log1p.zig").log1p;

  /// Use `std.math.asinh` from `std.math`. Defined as `@import("math/asinh.zig").asinh`.
  pub const asinh = @import("math/asinh.zig").asinh;

  /// Use `std.math.acosh` from `std.math`. Defined as `@import("math/acosh.zig").acosh`.
  pub const acosh = @import("math/acosh.zig").acosh;

  /// Use `std.math.atanh` from `std.math`. Defined as `@import("math/atanh.zig").atanh`.
  pub const atanh = @import("math/atanh.zig").atanh;

  /// Use `std.math.sinh` from `std.math`. Defined as `@import("math/sinh.zig").sinh`.
  pub const sinh = @import("math/sinh.zig").sinh;

  /// Use `std.math.cosh` from `std.math`. Defined as `@import("math/cosh.zig").cosh`.
  pub const cosh = @import("math/cosh.zig").cosh;

  /// Use `std.math.tanh` from `std.math`. Defined as `@import("math/tanh.zig").tanh`.
  pub const tanh = @import("math/tanh.zig").tanh;

  /// Use `std.math.gcd` from `std.math`. Defined as `@import("math/gcd.zig").gcd`.
  pub const gcd = @import("math/gcd.zig").gcd;

  /// Use `std.math.lcm` from `std.math`. Defined as `@import("math/lcm.zig").lcm`.
  pub const lcm = @import("math/lcm.zig").lcm;

  /// Use `std.math.gamma` from `std.math`. Defined as `@import("math/gamma.zig").gamma`.
  pub const gamma = @import("math/gamma.zig").gamma;

  /// Use `std.math.lgamma` from `std.math`. Defined as `@import("math/gamma.zig").lgamma`.
  pub const lgamma = @import("math/gamma.zig").lgamma;

  /// Sine trigonometric function on a floating point number.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @sin
  pub fn sin(value: anytype) @TypeOf(value) { unreachable; }

  /// Cosine trigonometric function on a floating point number.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @cos
  pub fn cos(value: anytype) @TypeOf(value) { unreachable; }

  /// Tangent trigonometric function on a floating point number.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @tan
  pub fn tan(value: anytype) @TypeOf(value) { unreachable; }

  /// Converts an angle in radians to degrees. T must be a float or comptime number or a vector of floats.
  pub fn radiansToDegrees(ang: anytype) if (@TypeOf(ang) == comptime_int) comptime_float else @TypeOf(ang) { unreachable; }

  /// Converts an angle in degrees to radians. T must be a float or comptime number or a vector of floats.
  pub fn degreesToRadians(ang: anytype) if (@TypeOf(ang) == comptime_int) comptime_float else @TypeOf(ang) { unreachable; }

  /// Base-e exponential function on a floating point number.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @exp
  pub fn exp(value: anytype) @TypeOf(value) { unreachable; }

  /// Base-2 exponential function on a floating point number.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @exp2
  pub fn exp2(value: anytype) @TypeOf(value) { unreachable; }

  /// Use `std.math.Complex` from `std.math`. Defined as `complex.Complex`.
  pub const Complex = complex.Complex;

  /// Given two types, returns the smallest one which is capable of holding the
  /// full range of the minimum value.
  pub fn Min(comptime A: type, comptime B: type) type { unreachable; }

  /// Odd sawtooth function
  /// ```
  ///         |
  ///      /  | /    /
  ///     /   |/    /
  ///  --/----/----/--
  ///   /    /|   /
  ///  /    / |  /
  ///         |
  /// ```
  /// Limit x to the half-open interval [-r, r).
  pub fn wrap(x: anytype, r: anytype) @TypeOf(x) { unreachable; }

  /// Odd ramp function
  /// ```
  ///         |  _____
  ///         | /
  ///         |/
  ///  -------/-------
  ///        /|
  ///  _____/ |
  ///         |
  /// ```
  /// Limit val to the inclusive range [lower, upper].
  pub fn clamp(val: anytype, lower: anytype, upper: anytype) @TypeOf(val, lower, upper) { unreachable; }

  /// Returns the product of a and b. Returns an error on overflow.
  pub fn mul(comptime T: type, a: T, b: T) (error{Overflow}!T) { unreachable; }

  /// Returns the sum of a and b. Returns an error on overflow.
  pub fn add(comptime T: type, a: T, b: T) (error{Overflow}!T) { unreachable; }

  /// Returns a - b, or an error on overflow.
  pub fn sub(comptime T: type, a: T, b: T) (error{Overflow}!T) { unreachable; }

  /// Subtract the input from zero with overflow checking. Handle the error if the negated value cannot fit the original type.
  pub fn negate(x: anytype) !@TypeOf(x) { unreachable; }

  /// Shifts a left by shift_amt. Returns an error on overflow. shift_amt
  /// is unsigned.
  pub fn shlExact(comptime T: type, a: T, shift_amt: Log2Int(T)) !T { unreachable; }

  /// Shifts left. Overflowed bits are truncated.
  /// A negative shift amount results in a right shift.
  pub fn shl(comptime T: type, a: T, shift_amt: anytype) T { unreachable; }

  /// Shifts right. Overflowed bits are truncated.
  /// A negative shift amount results in a left shift.
  pub fn shr(comptime T: type, a: T, shift_amt: anytype) T { unreachable; }

  /// Rotates right. Only unsigned values can be rotated.  Negative shift
  /// values result in shift modulo the bit count.
  pub fn rotr(comptime T: type, x: T, r: anytype) T { unreachable; }

  /// Rotates left. Only unsigned values can be rotated.  Negative shift
  /// values result in shift modulo the bit count.
  pub fn rotl(comptime T: type, x: T, r: anytype) T { unreachable; }

  /// Returns an unsigned int type that can hold the number of bits in T - 1.
  /// Suitable for 0-based bit indices of T.
  pub fn Log2Int(comptime T: type) type { unreachable; }

  /// Returns an unsigned int type that can hold the number of bits in T.
  pub fn Log2IntCeil(comptime T: type) type { unreachable; }

  /// Returns the smallest integer type that can hold both from and to.
  pub fn IntFittingRange(comptime from: comptime_int, comptime to: comptime_int) type { unreachable; }

  /// Divide numerator by denominator, rounding toward zero. Returns an
  /// error on overflow or when denominator is zero.
  pub fn divTrunc(comptime T: type, numerator: T, denominator: T) !T { unreachable; }

  /// Divide numerator by denominator, rounding toward negative
  /// infinity. Returns an error on overflow or when denominator is
  /// zero.
  pub fn divFloor(comptime T: type, numerator: T, denominator: T) !T { unreachable; }

  /// Divide numerator by denominator, rounding toward positive
  /// infinity. Returns an error on overflow or when denominator is
  /// zero.
  pub fn divCeil(comptime T: type, numerator: T, denominator: T) !T { unreachable; }

  /// Divide numerator by denominator. Return an error if quotient is
  /// not an integer, denominator is zero, or on overflow.
  pub fn divExact(comptime T: type, numerator: T, denominator: T) !T { unreachable; }

  /// Returns numerator modulo denominator, or an error if denominator is
  /// zero or negative. Negative numerators never result in negative
  /// return values.
  pub fn mod(comptime T: type, numerator: T, denominator: T) !T { unreachable; }

  /// Returns the remainder when numerator is divided by denominator, or
  /// an error if denominator is zero or negative. Negative numerators
  /// can give negative results.
  pub fn rem(comptime T: type, numerator: T, denominator: T) !T { unreachable; }

  /// Returns the negation of the integer parameter.
  /// Result is a signed integer.
  pub fn negateCast(x: anytype) !@Int(.signed, @bitSizeOf(@TypeOf(x))) { unreachable; }

  /// Cast an integer to a different integer type. If the value doesn't fit,
  /// return null.
  pub fn cast(comptime T: type, x: anytype) ?T { unreachable; }

  /// Use `std.math.AlignCastError` from `std.math`. Defined as `error{UnalignedMemory}`.
  pub const AlignCastError = error{UnalignedMemory};

  /// Align cast a pointer but return an error if it's the wrong alignment
  pub fn alignCast(comptime alignment: Alignment, ptr: anytype) AlignCastError!AlignCastResult(alignment, @TypeOf(ptr)) { unreachable; }

  /// Asserts `int > 0`.
  pub fn isPowerOfTwo(int: anytype) bool { unreachable; }

  /// Aligns the given integer type bit width to a width divisible by 8.
  pub fn ByteAlignedInt(comptime T: type) type { unreachable; }

  /// Rounds the given floating point number to the nearest integer.
  /// If two integers are equally close, rounds away from zero.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @round
  pub fn round(value: anytype) @TypeOf(value) { unreachable; }

  /// Rounds the given floating point number to an integer, towards zero.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @trunc
  pub fn trunc(value: anytype) @TypeOf(value) { unreachable; }

  /// Returns the largest integral value not greater than the given floating point number.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @floor
  pub fn floor(value: anytype) @TypeOf(value) { unreachable; }

  /// Returns the nearest power of two less than or equal to value, or
  /// zero if value is less than or equal to zero.
  pub fn floorPowerOfTwo(comptime T: type, value: T) T { unreachable; }

  /// Returns the smallest integral value not less than the given floating point number.
  /// Uses a dedicated hardware instruction when available.
  /// This is the same as calling the builtin @ceil
  pub fn ceil(value: anytype) @TypeOf(value) { unreachable; }

  /// Returns the next power of two (if the value is not already a power of two).
  /// Only unsigned integers can be used. Zero is not an allowed input.
  /// Result is a type with 1 more bit than the input type.
  pub fn ceilPowerOfTwoPromote(comptime T: type, value: T) @Int(@typeInfo(T).int.signedness, @typeInfo(T).int.bits + 1) { unreachable; }

  /// Returns the next power of two (if the value is not already a power of two).
  /// Only unsigned integers can be used. Zero is not an allowed input.
  /// If the value doesn't fit, returns an error.
  pub fn ceilPowerOfTwo(comptime T: type, value: T) (error{Overflow}!T) { unreachable; }

  /// Returns the next power of two (if the value is not already a power
  /// of two). Only unsigned integers can be used. Zero is not an
  /// allowed input. Asserts that the value fits.
  pub fn ceilPowerOfTwoAssert(comptime T: type, value: T) T { unreachable; }

  /// Return the log base 2 of integer value x, rounding down to the
  /// nearest integer.
  pub fn log2_int(comptime T: type, x: T) Log2Int(T) { unreachable; }

  /// Return the log base 2 of integer value x, rounding up to the
  /// nearest integer.
  pub fn log2_int_ceil(comptime T: type, x: T) Log2IntCeil(T) { unreachable; }

  /// Cast a value to a different type. If the value doesn't fit in, or
  /// can't be perfectly represented by, the new type, it will be
  /// converted to the closest possible representation.
  pub fn lossyCast(comptime T: type, value: anytype) T { unreachable; }

  /// Performs linear interpolation between *a* and *b* based on *t*.
  /// *t* ranges from 0.0 to 1.0, but may exceed these bounds.
  /// Supports floats and vectors of floats.
  ///
  /// This does not guarantee returning *b* if *t* is 1 due to floating-point errors.
  /// This is monotonic.
  pub fn lerp(a: anytype, b: anytype, t: anytype) @TypeOf(a, b, t) { unreachable; }

  /// Returns the maximum value of integer type T.
  pub fn maxInt(comptime T: type) comptime_int { unreachable; }

  /// Returns the minimum value of integer type T.
  pub fn minInt(comptime T: type) comptime_int { unreachable; }

  /// Multiply a and b. Return type is wide enough to guarantee no
  /// overflow.
  pub fn mulWide(comptime T: type, a: T, b: T) @Int(@typeInfo(T).int.signedness, @typeInfo(T).int.bits * 2) { unreachable; }

  /// See also `CompareOperator`.
  pub const Order = enum {

    /// Greater than (`>`)
    gt,

    /// Less than (`<`)
    lt,

    /// Equal (`==`)
    eq,

    /// Call `std.math.Order.invert(self: Order)`. The result type is `Order`.
    pub fn invert(self: Order) Order { unreachable; }

    /// Call `std.math.Order.differ(self: Order)`. The result type is `?Order`.
    pub fn differ(self: Order) ?Order { unreachable; }

    /// Call `std.math.Order.compare(self: Order, op: CompareOperator)`. The result type is `bool`.
    pub fn compare(self: Order, op: CompareOperator) bool { unreachable; }
  };

  /// Given two numbers, this function returns the order they are with respect to each other.
  pub fn order(a: anytype, b: anytype) Order { unreachable; }

  /// See also `Order`.
  pub const CompareOperator = enum {

    /// Less than (`<`)
    lt,

    /// Less than or equal (`<=`)
    lte,

    /// Equal (`==`)
    eq,

    /// Greater than or equal (`>=`)
    gte,

    /// Greater than (`>`)
    gt,

    /// Not equal (`!=`)
    neq,

    /// Reverse the direction of the comparison.
    /// Use when swapping the left and right hand operands.
    pub fn reverse(op: CompareOperator) CompareOperator { unreachable; }
  };

  /// This function does the same thing as comparison operators, however the
  /// operator is a runtime-known enum value. Works on any operands that
  /// support comparison operators.
  pub fn compare(a: anytype, op: CompareOperator, b: anytype) bool { unreachable; }

  /// Returns a mask of all ones if value is true,
  /// and a mask of all zeroes if value is false.
  /// Compiles to one instruction for register sized integers.
  pub fn boolMask(comptime MaskInt: type, value: bool) MaskInt { unreachable; }

  /// Return the mod of `num` with the smallest integer type
  pub fn comptimeMod(num: anytype, comptime denom: comptime_int) IntFittingRange(0, denom - 1) { unreachable; }

  /// The `std.math.F80` struct in `std.math`.
  pub const F80 = struct {

    /// Field of `std.math.F80` with type `u64`.
    fraction: u64,

    /// Field of `std.math.F80` with type `u16`.
    exp: u16,

    /// Call `std.math.F80.toFloat(self: F80)`. The result type is `f80`.
    pub fn toFloat(self: F80) f80 { unreachable; }

    /// Call `std.math.F80.fromFloat(x: f80)`. The result type is `F80`.
    pub fn fromFloat(x: f80) F80 { unreachable; }
  };

  /// Returns -1, 0, or 1.
  /// Supports integer and float types and vectors of integer and float types.
  /// Unsigned integer types will always return 0 or 1.
  /// The returned integer type is the smallest that fits the possible values.
  /// Branchless.
  pub fn sign(n: anytype) SignOf(@TypeOf(n)) { unreachable; }

  /// Increases the bit width of an integer by copying the most significant bit.
  /// This results in the input and output having the same arithmetic value, when
  /// interpreted as two's complement integers.
  pub fn signExtend(To: type, n: anytype) To { unreachable; }
};
