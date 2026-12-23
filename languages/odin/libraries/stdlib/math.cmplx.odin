import "core:math/cmplx"

// Use `import "core:math/cmplx"` for cmplx support. The module provides `acos_complex128`, `acos_complex32`, `acos_complex64` and `acosh_complex128`.
package math_cmplx
  // Compute the inverse cosine and return the angle in radians.
  acos_complex128 :: proc(x: complex128) -> complex128
  // Compute the inverse cosine and return the angle in radians.
  acos_complex32 :: proc(x: complex32) -> complex32
  // Compute the inverse cosine and return the angle in radians.
  acos_complex64 :: proc(x: complex64) -> complex64
  // Compute the inverse hyperbolic cosine.
  acosh_complex128 :: proc(x: complex128) -> complex128
  // Compute the inverse hyperbolic cosine.
  acosh_complex32 :: proc(x: complex32) -> complex32
  // Compute the inverse hyperbolic cosine.
  acosh_complex64 :: proc(x: complex64) -> complex64
  // Compute the inverse sine and return the angle in radians.
  asin_complex128 :: proc(x: complex128) -> complex128
  // Compute the inverse sine and return the angle in radians.
  asin_complex32 :: proc(x: complex32) -> complex32
  // Compute the inverse sine and return the angle in radians.
  asin_complex64 :: proc(x: complex64) -> complex64
  // Compute the inverse hyperbolic sine.
  asinh_complex128 :: proc(x: complex128) -> complex128
  // Compute the inverse hyperbolic sine.
  asinh_complex32 :: proc(x: complex32) -> complex32
  // Compute the inverse hyperbolic sine.
  asinh_complex64 :: proc(x: complex64) -> complex64
  // Compute the inverse tangent and return the angle in radians.
  atan_complex128 :: proc(x: complex128) -> complex128
  // Compute the inverse tangent and return the angle in radians.
  atan_complex32 :: proc(x: complex32) -> complex32
  // Compute the inverse tangent and return the angle in radians.
  atan_complex64 :: proc(x: complex64) -> complex64
  // Compute the inverse hyperbolic tangent.
  atanh_complex128 :: proc(x: complex128) -> complex128
  // Compute the inverse hyperbolic tangent.
  atanh_complex32 :: proc(x: complex32) -> complex32
  // Compute the inverse hyperbolic tangent.
  atanh_complex64 :: proc(x: complex64) -> complex64
  // Compute the cosine of the angle supplied in radians.
  cos_complex128 :: proc(x: complex128) -> complex128
  // Compute the cosine of the angle supplied in radians.
  cos_complex32 :: proc(x: complex32) -> complex32
  // Compute the cosine of the angle supplied in radians.
  cos_complex64 :: proc(x: complex64) -> complex64
  // Compute the hyperbolic cosine.
  cosh_complex128 :: proc(x: complex128) -> complex128
  // Compute the hyperbolic cosine.
  cosh_complex32 :: proc(x: complex32) -> complex32
  // Compute the hyperbolic cosine.
  cosh_complex64 :: proc(x: complex64) -> complex64
  // Cot complex128 for `math.cmplx`. Usage: `math_cmplx.cot_complex128(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/cmplx/cmplx_trig.odin#L251)
  cot_complex128 :: proc(x: complex128) -> complex128
  // Returns `complex32(cot_complex128(complex128(x)))`.
  cot_complex32 :: proc(x: complex32) -> complex32
  // Returns `complex64(cot_complex128(complex128(x)))`.
  cot_complex64 :: proc(x: complex64) -> complex64
  // Compute `e` raised to the input power.
  exp_complex128 :: proc(x: complex128) -> complex128
  // Compute `e` raised to the input power.
  exp_complex32 :: proc(x: complex32) -> complex32
  // Compute `e` raised to the input power.
  exp_complex64 :: proc(x: complex64) -> complex64
  // Inf complex128 for `math.cmplx`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/cmplx/cmplx.odin#L419)
  inf_complex128 :: proc() -> complex128
  // Inf complex32 for `math.cmplx`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/cmplx/cmplx.odin#L411)
  inf_complex32 :: proc() -> complex32
  // Inf complex64 for `math.cmplx`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/cmplx/cmplx.odin#L415)
  inf_complex64 :: proc() -> complex64
  // Check for infinite values.
  is_inf_complex128 :: proc(x: complex128) -> bool
  // Check for infinite values.
  is_inf_complex32 :: proc(x: complex32) -> bool
  // Check for infinite values.
  is_inf_complex64 :: proc(x: complex64) -> bool
  // Check for NaN values.
  is_nan_complex128 :: proc(x: complex128) -> bool
  // Check for NaN values.
  is_nan_complex32 :: proc(x: complex32) -> bool
  // Check for NaN values.
  is_nan_complex64 :: proc(x: complex64) -> bool
  // Compute the natural logarithm of the input.
  ln_complex128 :: proc(x: complex128) -> complex128
  // Compute the natural logarithm of the input.
  ln_complex32 :: proc(x: complex32) -> complex32
  // Compute the natural logarithm of the input.
  ln_complex64 :: proc(x: complex64) -> complex64
  // Compute the decimal logarithm. Positive powers of ten map to their exponents.
  log10_complex128 :: proc(x: complex128) -> complex128
  // Compute the decimal logarithm. Positive powers of ten map to their exponents.
  log10_complex32 :: proc(x: complex32) -> complex32
  // Compute the decimal logarithm. Positive powers of ten map to their exponents.
  log10_complex64 :: proc(x: complex64) -> complex64
  // Returns `complex(math.nan_f64(), math.nan_f64())`.
  nan_complex128 :: proc() -> complex128
  // Returns `complex(math.nan_f16(), math.nan_f16())`.
  nan_complex32 :: proc() -> complex32
  // Returns `complex(math.nan_f32(), math.nan_f32())`.
  nan_complex64 :: proc() -> complex64
  // Returns `math.atan2(imag(x), real(x))`.
  phase_complex128 :: proc(x:  complex128) -> f64
  // Returns `f16(phase_complex64(complex64(x)))`.
  phase_complex32 :: proc(x:  complex32) -> f16
  // Returns `math.atan2(imag(x), real(x))`.
  phase_complex64 :: proc(x:  complex64) -> f32
  // Returns `abs(x), phase(x)`.
  polar_complex128 :: proc(x: complex128) -> (r, θ: f64)
  // Returns `abs(x), phase(x)`.
  polar_complex32 :: proc(x: complex32) -> (r, θ: f16)
  // Returns `abs(x), phase(x)`.
  polar_complex64 :: proc(x: complex64) -> (r, θ: f32)
  // Raise the base to the supplied exponent.
  pow_complex128 :: proc(x, y: complex128) -> complex128
  // Raise the base to the supplied exponent. Returns `complex32(pow_complex128(complex128(x), complex128(y)))`.
  pow_complex32 :: proc(x, y: complex32) -> complex32
  // Raise the base to the supplied exponent. Returns `complex64(pow_complex128(complex128(x), complex128(y)))`.
  pow_complex64 :: proc(x, y: complex64) -> complex64
  // Rect complex128 for `math.cmplx`. When `θ == 0`, returns `complex(r, θ * math.copy_sign(1, r))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/cmplx/cmplx.odin#L379)
  rect_complex128 :: proc(r, θ: f64) -> complex128
  // Returns `complex32(rect_complex128(f64(r), f64(θ)))`.
  rect_complex32 :: proc(r, θ: f16) -> complex32
  // Returns `complex64(rect_complex128(f64(r), f64(θ)))`.
  rect_complex64 :: proc(r, θ: f32) -> complex64
  // Compute the sine of the angle supplied in radians.
  sin_complex128 :: proc(x: complex128) -> complex128
  // Compute the sine of the angle supplied in radians.
  sin_complex32 :: proc(x: complex32) -> complex32
  // Compute the sine of the angle supplied in radians.
  sin_complex64 :: proc(x: complex64) -> complex64
  // Compute the hyperbolic sine.
  sinh_complex128 :: proc(x: complex128) -> complex128
  // Compute the hyperbolic sine.
  sinh_complex32 :: proc(x: complex32) -> complex32
  // Compute the hyperbolic sine.
  sinh_complex64 :: proc(x: complex64) -> complex64

  // sqrt_complex128 returns the square root of x. The result r is chosen so that real(r) ≥ 0 and imag(r) has the same sign as imag(x).
  sqrt_complex128 :: proc(x: complex128) -> complex128

  // sqrt_complex32 returns the square root of x. The result r is chosen so that real(r) ≥ 0 and imag(r) has the same sign as imag(x).
  sqrt_complex32 :: proc(x: complex32) -> complex32

  // sqrt_complex64 returns the square root of x. The result r is chosen so that real(r) ≥ 0 and imag(r) has the same sign as imag(x).
  sqrt_complex64 :: proc(x: complex64) -> complex64
  // Compute the tangent of the angle supplied in radians.
  tan_complex128 :: proc(x: complex128) -> complex128
  // Compute the tangent of the angle supplied in radians.
  tan_complex32 :: proc(x: complex32) -> complex32
  // Compute the tangent of the angle supplied in radians.
  tan_complex64 :: proc(x: complex64) -> complex64
  // Compute the hyperbolic tangent.
  tanh_complex128 :: proc(x: complex128) -> complex128
  // Compute the hyperbolic tangent.
  tanh_complex32 :: proc(x: complex32) -> complex32
  // Compute the hyperbolic tangent.
  tanh_complex64 :: proc(x: complex64) -> complex64
