use math;

// Import `math` to use these exported functions.
export namespace math {

  // Returns the binary representation of the given f64.
  export fn f64bits(n: f64) u64;

  // Returns the binary representation of the given f32.
  export fn f32bits(n: f32) u32;

  // Returns f64 with the given binary representation.
  export fn f64frombits(n: u64) f64;

  // Returns f32 with the given binary representation.
  export fn f32frombits(n: u32) f32;

  // Returns true if the given floating-point number is NaN.
  export fn isnan(n: f64) bool;

  // Returns true if the given floating-point number is infinite.
  export fn isinf(n: f64) bool;

  // Returns true if the given f64 is normal.
  export fn isnormalf64(n: f64) bool;

  // Returns true if the given f32 is normal.
  export fn isnormalf32(n: f32) bool;

  // Returns true if the given f64 is subnormal.
  export fn issubnormalf64(n: f64) bool;

  // Returns true if the given f32 is subnormal.
  export fn issubnormalf32(n: f32) bool;

  // Returns the absolute value of f64 n.
  export fn absf64(n: f64) f64;

  // Returns the absolute value of f32 n.
  export fn absf32(n: f32) f32;

  // Returns 1 if x is positive and -1 if x is negative. Note that zero is also
  // signed.
  export fn signf64(x: f64) i64;

  // Returns 1 if x is positive and -1 if x is negative. Note that zero is also
  // signed.
  export fn signf32(x: f32) i64;

  // Returns whether or not x is positive.
  export fn ispositivef64(x: f64) bool;

  // Returns whether or not x is positive.
  export fn ispositivef32(x: f32) bool;

  // Returns whether or not x is negative.
  export fn isnegativef64(x: f64) bool;

  // Returns whether or not x is negative.
  export fn isnegativef32(x: f32) bool;

  // Returns x, but with the sign of y.
  export fn copysignf64(x: f64, y: f64) f64;

  // Returns x, but with the sign of y.
  export fn copysignf32(x: f32, y: f32) f32;

  // Takes a potentially subnormal f64 n and returns a normal f64 normal_float
  // and an exponent exp such that n == normal_float * 2^{exp}.
  export fn normalizef64(n: f64) (f64, i64);

  // Takes a potentially subnormal f32 n and returns a normal f32 normal_float
  // and an exponent exp such that n == normal_float * 2^{exp}.
  export fn normalizef32(n: f32) (f32, i64);

  // Breaks a f64 down into its mantissa and exponent. The mantissa will be
  // between 0.5 and 1.
  export fn frexpf64(n: f64) (f64, i64);

  // Breaks a f32 down into its mantissa and exponent. The mantissa will be
  // between 0.5 and 1.
  export fn frexpf32(n: f32) (f32, i64);

  // Creates an f64 from a mantissa and an exponent.
  export fn ldexpf64(mantissa: f64, exp: i64) f64;

  // Creates an f32 from a mantissa and an exponent.
  export fn ldexpf32(mantissa: f32, exp: i64) f32;

  // Returns the integer and fractional parts of an f64.
  export fn modfracf64(n: f64) (f64, f64);

  // Returns the integer and fractional parts of an f32.
  export fn modfracf32(n: f32) (f32, f32);

  // Returns the f32 that is closest to 'x' in direction of 'y'. Returns NaN
  // if either parameter is NaN. Returns 'x' if both parameters are same.
  export fn nextafterf32(x: f32, y: f32) f32;

  // Returns the f64 that is closest to 'x' in direction of 'y' Returns NaN
  // if either parameter is NaN. Returns 'x' if both parameters are same.
  export fn nextafterf64(x: f64, y: f64) f64;

  // Returns the absolute value of signed integer n.
  export fn absi8(n: i8) u8;

  // Returns the absolute value of signed integer n.
  export fn absi16(n: i16) u16;

  // Returns the absolute value of signed integer n.
  export fn absi32(n: i32) u32;

  // Returns the absolute value of signed integer n.
  export fn absi64(n: i64) u64;

  // Returns the absolute value of signed integer n.
  export fn absi(n: int) uint;

  // Return 1 if n is positive, -1 if it's negative and 0 if it's 0.
  export fn signi8(n: i8) i8;

  // Return 1 if n is positive, -1 if it's negative and 0 if it's 0.
  export fn signi16(n: i16) i16;

  // Return 1 if n is positive, -1 if it's negative and 0 if it's 0.
  export fn signi32(n: i32) i32;

  // Return 1 if n is positive, -1 if it's negative and 0 if it's 0.
  export fn signi64(n: i64) i64;

  // Return 1 if n is positive, -1 if it's negative and 0 if it's 0.
  export fn signi(n: int) i64;

  // Return x to the power of n (a positive integer)
  export fn powi64(x: i64, n: uint) i64;

  // Returns whether x and y are within tol of each other.
  export fn isclosef64(x: f64, y: f64, tol: f64 = STANDARD_TOL) bool;

  // Returns whether x and y are within tol of each other.
  export fn isclosef32(x: f32, y: f32, tol: f32 = STANDARD_TOL) bool;

  // Returns the natural logarithm of x.
  export fn logf64(x: f64) f64;

  // Returns the decimal logarithm of x.
  export fn log10f64(x: f64) f64;

  // Returns the binary logarithm of x.
  export fn log2f64(x: f64) f64;

  // Returns the natural logarithm of 1 plus its argument x.
  // It is more accurate than log(1 + x) when x is near zero.
  export fn log1pf64(x: f64) f64;

  // Returns e^r * 2^k where r = hi - lo and |r| <= (ln(2) / 2).
  export fn expmultif64(hi: f64, lo: f64, k: i64) f64;

  // Returns e^x.
  export fn expf64(x: f64) f64;

  // Returns 2^x.
  export fn exp2f64(x: f64) f64;

  // Returns the non-negative square root of x.
  export fn sqrtf64(x: f64) f64;

  // Returns x^p.
  export fn powf64(x: f64, p: f64) f64;

  // Returns the greatest integer value less than or equal to x.
  export fn floorf64(x: f64) f64;

  // Returns the least integer value greater than or equal to x.
  export fn ceilf64(x: f64) f64;

  // Returns the integer value of x.
  export fn truncf64(x: f64) f64;

  // Returns the nearest integer, rounding half away from zero.
  export fn roundf64(x: f64) f64;

  // Returns the floating-point remainder of x / y. The magnitude of the result
  // is less than y and its sign agrees with that of x.
  export fn modf64(x: f64, y: f64) f64;

  // Returns the cosine of x, in radians.
  export fn cosf64(x: f64) f64;

  // Returns the sine of x, in radians.
  export fn sinf64(x: f64) f64;

  // Returns the tangent of x, in radians.
  export fn tanf64(x: f64) f64;

  // Returns the arcsine, in radians, of x.
  export fn asinf64(x: f64) f64;

  // Returns the arccosine, in radians, of x.
  export fn acosf64(x: f64) f64;

  // Returns the arctangent, in radians, of x.
  export fn atanf64(x: f64) f64;

  // Returns the hyperbolic sine of x.
  export fn sinhf64(x: f64) f64;

  // Returns the hyperbolic cosine of x.
  export fn coshf64(x: f64) f64;

  // Returns the hyperbolic tangent of x.
  export fn tanhf64(x: f64) f64;

  // Returns the inverse hyperbolic sine of x.
  export fn asinhf64(x: f64) f64;

  // Returns the inverse hyperbolic cosine of x.
  export fn acoshf64(x: f64) f64;

  // Returns the inverse hyperbolic tangent of x.
  export fn atanhf64(x: f64) f64;

  // Returns the arctangent, in radians, of y / x.
  export fn atan2f64(y: f64, x: f64) f64;

  // Returns the square root of a*a + b*b, taking care to avoid unnecessary
  // overflow and underflow.
  export fn hypotf64(a: f64, b: f64) f64;

  // Returns the minimum number of bits required to represent x.
  export fn bit_size(x: u64) u8;

  // Returns the number of leading zero bits in x
  // The result is size(uint) * 8 for x == 0.
  export fn leading_zeros_u(x: uint) u8;

  // Returns the number of leading zero bits in x
  // The result is 8 for x == 0.
  export fn leading_zeros_u8(x: u8) u8;

  // Returns the number of leading zero bits in x
  // The result is 16 for x == 0.
  export fn leading_zeros_u16(x: u16) u8;

  // Returns the number of leading zero bits in x
  // The result is 32 for x == 0.
  export fn leading_zeros_u32(x: u32) u8;

  // Returns the number of leading zero bits in x
  // The result is 64 for x == 0.
  export fn leading_zeros_u64(x: u64) u8;

  // Returns the number of trailing zero bits in x
  // The result is size(uint) * 8 for x == 0.
  export fn trailing_zeros_u(x: uint) u8;

  // Returns the number of trailing zero bits in x
  // The result is 8 for x == 0.
  export fn trailing_zeros_u8(x: u8) u8;

  // Returns the number of trailing zero bits in x
  // The result is 16 for x == 0.
  export fn trailing_zeros_u16(x: u16) u8;

  // Returns the number of trailing zero bits in x
  // The result is 32 for x == 0.
  export fn trailing_zeros_u32(x: u32) u8;

  // Returns the number of trailing zero bits in x
  // The result is 64 for x == 0.
  export fn trailing_zeros_u64(x: u64) u8;

  // Returns the number of bits set (the population count) of x.
  export fn popcount(x: u64) u8;

  // Returns the 64-bit product of x and y: (hi, lo) = x * y
  // with the product bits' upper half returned in hi and the lower
  // half returned in lo.
  export fn mulu32(x: u32, y: u32) (u32, u32);

  // Returns the 128-bit product of x and y: (hi, lo) = x * y
  // with the product bits' upper half returned in hi and the lower
  // half returned in lo.
  export fn mulu64(x: u64, y: u64) (u64, u64);

  // Returns the product of x and y: (hi, lo) = x * y
  // with the product bits' upper half returned in hi and the lower
  // half returned in lo.
  export fn mulu(x: uint, y: uint) (uint, uint);

  // Returns the quotient and remainder of (hi, lo) divided by y:
  // quo = (hi, lo) / y, rem = (hi, lo) % y with the dividend bits' upper
  // half in parameter hi and the lower half in parameter lo.
  // Aborts if y == 0 (division by zero) or y <= hi (quotient overflow).
  export fn divu32(hi: u32, lo: u32, y: u32) (u32, u32);

  // Returns the quotient and remainder of (hi, lo) divided by y:
  // quo = (hi, lo) / y, rem = (hi, lo) % y with the dividend bits' upper
  // half in parameter hi and the lower half in parameter lo.
  // Aborts if y == 0 (division by zero) or y <= hi (quotient overflow).
  export fn divu64(hi: u64, lo: u64, y: u64) (u64, u64);

  // Returns the quotient and remainder of (hi, lo) divided by y:
  // quo = (hi, lo) / y, rem = (hi, lo) % y with the dividend bits' upper
  // half in parameter hi and the lower half in parameter lo.
  // Aborts if y == 0 (division by zero) or y <= hi (quotient overflow).
  export fn divu(hi: uint, lo: uint, y: uint) (uint, uint);

  // Returns the remainder of (hi, lo) divided by y.
  // Aborts if y == 0 (division by zero) but, unlike `divu32`, it doesn't abort
  // on a quotient overflow.
  export fn remu32(hi: u32, lo: u32, y: u32) u32;

  // Returns the remainder of (hi, lo) divided by y.
  // Aborts if y == 0 (division by zero) but, unlike `divu64`, it doesn't abort
  // on a quotient overflow.
  export fn remu64(hi: u64, lo: u64, y: u64) u64;

  // Returns the remainder of (hi, lo) divided by y.
  // Aborts if y == 0 (division by zero) but, unlike `divu`, it doesn't abort on
  // a quotient overflow.
  export fn remu(hi: uint, lo: uint, y: uint) uint;

  // Returns the greatest common divisor of a and b.
  export fn gcd(a: u64, b: u64) u64;

}
