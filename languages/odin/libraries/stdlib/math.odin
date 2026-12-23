import "core:math"

// Import `"core:math"` for numeric functions, constants and angle conversions. Trigonometric functions use radians. For a quarter turn, evaluate `math.sin(math.PI / 2)`.
package math
  // Compute the inverse cosine and return the angle in radians.
  acos_f16 :: proc(x: f16) -> f16
  // Compute the inverse cosine and return the angle in radians.
  acos_f16be :: proc(x: f16be) -> f16be
  // Compute the inverse cosine and return the angle in radians.
  acos_f16le :: proc(x: f16le) -> f16le
  // Compute the inverse cosine and return the angle in radians.
  acos_f32 :: proc(x: f32) -> f32
  // Compute the inverse cosine and return the angle in radians.
  acos_f32be :: proc(x: f32be) -> f32be
  // Compute the inverse cosine and return the angle in radians.
  acos_f32le :: proc(x: f32le) -> f32le
  // Compute the inverse cosine and return the angle in radians.
  acos_f64 :: proc(x: f64) -> f64
  // Compute the inverse cosine and return the angle in radians.
  acos_f64be :: proc(x: f64be) -> f64be
  // Compute the inverse cosine and return the angle in radians.
  acos_f64le :: proc(x: f64le) -> f64le
  // Compute the inverse hyperbolic cosine.
  acosh :: proc(y: $T) -> T where intrinsics.type_is_float(T)
  // Return the angular difference accounting for wraparound at a full turn.
  angle_diff :: proc(a, b: $T) -> T where intrinsics.type_is_numeric(T), !intrinsics.type_is_array(T)
  // Interpolate between angles while accounting for wraparound at a full turn. Returns `a + angle_diff(a, b) * t`.
  angle_lerp :: proc(a, b, t: $T) -> T where intrinsics.type_is_numeric(T), !intrinsics.type_is_array(T)
  // Compute the inverse sine and return the angle in radians.
  asin_f16 :: proc(x: f16) -> f16
  // Compute the inverse sine and return the angle in radians.
  asin_f16be :: proc(x: f16be) -> f16be
  // Compute the inverse sine and return the angle in radians.
  asin_f16le :: proc(x: f16le) -> f16le
  // Compute the inverse sine and return the angle in radians.
  asin_f32 :: proc(x: f32) -> f32
  // Compute the inverse sine and return the angle in radians.
  asin_f32be :: proc(x: f32be) -> f32be
  // Compute the inverse sine and return the angle in radians.
  asin_f32le :: proc(x: f32le) -> f32le
  // Compute the inverse sine and return the angle in radians.
  asin_f64 :: proc(x: f64) -> f64
  // Compute the inverse sine and return the angle in radians.
  asin_f64be :: proc(x: f64be) -> f64be
  // Compute the inverse sine and return the angle in radians.
  asin_f64le :: proc(x: f64le) -> f64le
  // Compute the inverse hyperbolic sine.
  asinh :: proc(y: $T) -> T where intrinsics.type_is_float(T)

  // Return the arc tangent of x, in radians. Defined on the domain of [-∞, ∞] with a range of [-π/2, π/2]
  atan :: proc(x: $T) -> T where intrinsics.type_is_float(T)
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f16 :: proc(y, x: f16) -> f16
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f16be :: proc(y, x: f16be) -> f16be
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f16le :: proc(y, x: f16le) -> f16le
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f32 :: proc(y, x: f32) -> f32
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f32be :: proc(y, x: f32be) -> f32be
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f32le :: proc(y, x: f32le) -> f32le
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f64 :: proc(y, x: f64) -> f64
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f64be :: proc(y, x: f64be) -> f64be
  // Compute the signed angle in radians from the positive x-axis, using both component signs to choose the quadrant.
  atan2_f64le :: proc(y, x: f64le) -> f64le
  // Compute the inverse hyperbolic tangent.
  atanh :: proc(y: $T) -> T where intrinsics.type_is_float(T)
  // Returns `t / (((1/b) - 2) * (1 - t) + 1)`.
  bias :: proc(t, b: $T) -> T where intrinsics.type_is_float(T)
  // Count selections of `k` items from `n` without regard to order.
  binomial :: proc(n, k: int) -> int
  // Compute the real cube root, preserving the sign of negative inputs.
  cbrt_f16 :: proc(x: f16) -> f16
  // Compute the real cube root, preserving the sign of negative inputs.
  cbrt_f32 :: proc(x: f32) -> f32

  // cbrt returns the cube root of x.
  cbrt_f64 :: proc(x: f64) -> f64
  // Classify f16 for `math`. When `i < 0`, returns `.Neg_Zero`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1543)
  classify_f16 :: proc(x: f16) -> Float_Class
  // Classify f32 for `math`. When `i < 0`, returns `.Neg_Zero`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1570)
  classify_f32 :: proc(x: f32) -> Float_Class
  // Classify f64 for `math`. When `i < 0`, returns `.Neg_Zero`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1597)
  classify_f64 :: proc(x: f64) -> Float_Class
  // Combine the magnitude of the first input with the sign of the second, including signed zero.
  copy_sign_f16 :: proc(x, y: f16) -> f16
  // Combine the magnitude of the first input with the sign of the second, including signed zero.
  copy_sign_f32 :: proc(x, y: f32) -> f32
  // Combine the magnitude of the first input with the sign of the second, including signed zero.
  copy_sign_f64 :: proc(x, y: f64) -> f64
  // Compute the cosine of the angle supplied in radians.
  cos_f16 :: proc(θ: f16) -> f16
  // Compute the cosine of the angle supplied in radians.
  cos_f32 :: proc(θ: f32) -> f32
  // Compute the cosine of the angle supplied in radians.
  cos_f64 :: proc(θ: f64) -> f64
  // Compute the hyperbolic cosine.
  cosh :: proc(y: $T) -> T where intrinsics.type_is_float(T)
  // Count the digits required to represent the integer in the requested radix.
  count_digits_of_base :: proc(value: $T, $base: int) -> (digits: int) where intrinsics.type_is_integer(T)
  // Compute prefix sums. Each output element includes all input values up to and including that position.
  cumsum :: proc(dst, src: $T/[]$E) -> T
  // Compute prefix sums. Each output element includes all input values up to and including that position.
  cumsum_inplace :: proc(x: $T/[]$E)
  // Compute the Gaussian error function or its complementary form. `erfc` avoids subtracting a near-one result from one.
  erf_f64 :: proc(x: f64) -> f64
  // Compute the Gaussian error function or its complementary form. `erfc` avoids subtracting a near-one result from one.
  erfc_f64 :: proc(x: f64) -> f64
  // Compute `e` raised to the input power.
  exp_f16 :: proc(x: f16) -> f16
  // Compute `e` raised to the input power.
  exp_f32 :: proc(x: f32) -> f32
  // Compute `e` raised to the input power.
  exp_f64 :: proc(x: f64) -> f64
  // Compute the product of the positive integers through the input. Choose a result type large enough to hold it.
  factorial :: proc(n: int) -> int
  // Compute the quotient or remainder using division rounded toward negative infinity. The divisor must be nonzero.
  floor_div :: proc(x, y: $T) -> T
  // Round toward negative infinity to the greatest integer less than or equal to the input.
  floor_f16 :: proc(x: f16) -> f16
  // Round toward negative infinity to the greatest integer less than or equal to the input.
  floor_f32 :: proc(x: f32) -> f32
  // Round toward negative infinity to the greatest integer less than or equal to the input.
  floor_f64 :: proc(x: f64) -> f64
  // Compute the quotient or remainder using division rounded toward negative infinity. The divisor must be nonzero.
  floor_mod :: proc(x, y: $T) -> T
  // Evaluate the product of the first two inputs plus the third using a fused multiply-add operation.
  fmuladd_f16 :: proc(a, b, c: f16) -> f16
  // Evaluate the product of the first two inputs plus the third using a fused multiply-add operation.
  fmuladd_f32 :: proc(a, b, c: f32) -> f32
  // Evaluate the product of the first two inputs plus the third using a fused multiply-add operation.
  fmuladd_f64 :: proc(a, b, c: f64) -> f64
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f16 :: proc(x: f16) -> (significand: f16,   exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f16be :: proc(x: f16be) -> (significand: f16be, exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f16le :: proc(x: f16le) -> (significand: f16le, exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f32 :: proc(x: f32) -> (significand: f32,   exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f32be :: proc(x: f32be) -> (significand: f32be, exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f32le :: proc(x: f32le) -> (significand: f32le, exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f64 :: proc(f: f64) -> (significand: f64, exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f64be :: proc(x: f64be) -> (significand: f64be, exponent: int)
  // Split a floating-point value into a significand and a power-of-two exponent. Reconstruct it with `ldexp`.
  frexp_f64le :: proc(x: f64le) -> (significand: f64le, exponent: int)
  // Gain for `math`. When `t < 0.5`, returns `bias(t*2, g) * 0.5`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L590)
  gain :: proc(t, g: $T) -> T where intrinsics.type_is_float(T)
  // Evaluate the gamma function or its logarithmic form. For positive integers `Γ(n + 1) = n!`.
  gamma_f64 :: proc(x: f64) -> f64
  // Compute the greatest common divisor of two integers.
  gcd :: proc(x, y: $T) -> T
  // Compute the length of a right triangle’s hypotenuse from its two legs.
  hypot_f16 :: proc(x, y: f16) -> (r: f16)
  // Compute the length of a right triangle’s hypotenuse from its two legs.
  hypot_f32 :: proc(x, y: f32) -> (r: f32)
  // Compute the length of a right triangle’s hypotenuse from its two legs.
  hypot_f64 :: proc(x, y: f64) -> (r: f64)
  // Ilogb f16 for `math`. Usage: `math.ilogb_f16(val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L2451)
  ilogb_f16 :: proc(val: f16) -> int
  // Ilogb f32 for `math`. Usage: `math.ilogb_f32(val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L2461)
  ilogb_f32 :: proc(val: f32) -> int
  // Ilogb f64 for `math`. Usage: `math.ilogb_f64(val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L2471)
  ilogb_f64 :: proc(val: f64) -> int
  // Returns `f16(inf_f64(sign))`.
  inf_f16 :: proc(sign: int) -> f16
  // Returns `f16be(inf_f64(sign))`.
  inf_f16be :: proc(sign: int) -> f16be
  // Returns `f16le(inf_f64(sign))`.
  inf_f16le :: proc(sign: int) -> f16le
  // Returns `f32(inf_f64(sign))`.
  inf_f32 :: proc(sign: int) -> f32
  // Returns `f32be(inf_f64(sign))`.
  inf_f32be :: proc(sign: int) -> f32be
  // Returns `f32le(inf_f64(sign))`.
  inf_f32le :: proc(sign: int) -> f32le
  // Inf f64 for `math`. When `sign >= 0`, returns `0h7ff00000_00000000`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1739)
  inf_f64 :: proc(sign: int) -> f64
  // Returns `f64be(inf_f64(sign))`.
  inf_f64be :: proc(sign: int) -> f64be
  // Returns `f64le(inf_f64(sign))`.
  inf_f64le :: proc(sign: int) -> f64le

  // is_inf reports whether f is an infinity, according to sign. If sign > 0, is_inf reports whether f is positive infinity. If sign < 0, is_inf reports whether f is negative infinity. If sign == 0, is_inf reports whether f is either infinity.
  is_inf_f16 :: proc(x: f16, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f16be :: proc(x: f16be, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f16le :: proc(x: f16le, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f32 :: proc(x: f32, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f32be :: proc(x: f32be, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f32le :: proc(x: f32le, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f64 :: proc(x: f64, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f64be :: proc(x: f64be, sign: int = 0) -> bool
  // Check for infinite values.
  is_inf_f64le :: proc(x: f64le, sign: int = 0) -> bool
  // Check whether the input is a positive integer with exactly one bit set. Returns `x > 0 && (x & (x-1)) == 0`.
  is_power_of_two :: proc(x: int) -> bool
  // Compute the least common multiple of two integers.
  lcm :: proc(x, y: $T) -> T
  // Scale a floating-point value by two raised to an integer exponent.
  ldexp_f64 :: proc(val: f64, exp: int) -> f64
  // Evaluate the gamma function or its logarithmic form. For positive integers `Γ(n + 1) = n!`.
  lgamma_f64 :: proc(x: f64) -> (lgamma: f64, sign: int)
  // Compute the natural logarithm of the input.
  ln_f64 :: proc(x: f64) -> f64
  // Compute the decimal logarithm. Positive powers of ten map to their exponents.
  log10_f64 :: proc(x: f64) -> f64
  // Evaluate `log(1 + x)` while retaining precision for inputs close to zero.
  log1p_f64 :: proc(x: f64) -> f64
  // Compute the logarithm to base two. Exact powers of two have integer logarithms.
  log2_f64 :: proc(x: f64) -> f64
  // Compute the logarithm in the requested base.
  log_f64 :: proc(x, base: f64) -> f64
  // Logb f16 for `math`. Usage: `math.logb_f16(val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L2499)
  logb_f16 :: proc(val: f16) -> f16
  // Logb f32 for `math`. Usage: `math.logb_f32(val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L2508)
  logb_f32 :: proc(val: f32) -> f32
  // Logb f64 for `math`. Usage: `math.logb_f64(val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L2517)
  logb_f64 :: proc(val: f64) -> f64
  // Returns `f16(mod_f64(f64(x), f64(y)))`.
  mod_f16 :: proc(x, y: f16) -> (n: f16)
  // Returns `f32(mod_f64(f64(x), f64(y)))`.
  mod_f32 :: proc(x, y: f32) -> (n: f32)
  // Mod f32be for `math`. Usage: `math.mod_f32be(x, y)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1260)
  mod_f32be :: proc(x, y: f32be) -> (n: f32be)
  // Mod f32le for `math`. Usage: `math.mod_f32le(x, y)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1258)
  mod_f32le :: proc(x, y: f32le) -> (n: f32le)
  // Mod f64 for `math`. Usage: `math.mod_f64(x, y)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1262)
  mod_f64 :: proc(x, y: f64) -> (n: f64)
  // Mod f64be for `math`. Usage: `math.mod_f64be(x, y)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1293)
  mod_f64be :: proc(x, y: f64be) -> (n: f64be)
  // Mod f64le for `math`. Usage: `math.mod_f64le(x, y)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1291)
  mod_f64le :: proc(x, y: f64le) -> (n: f64le)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f16 :: proc(x: f16) -> (int: f16, frac: f16)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f16be :: proc(x: f16be) -> (int: f16be, frac: f16be)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f16le :: proc(x: f16le) -> (int: f16le, frac: f16le)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f32 :: proc(x: f32) -> (int: f32, frac: f32)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f32be :: proc(x: f32be) -> (int: f32be, frac: f32be)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f32le :: proc(x: f32le) -> (int: f32le, frac: f32le)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f64 :: proc(x: f64) -> (int: f64, frac: f64)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f64be :: proc(x: f64be) -> (int: f64be, frac: f64be)
  // Separate a floating-point value into its integral and fractional parts.
  modf_f64le :: proc(x: f64le) -> (int: f64le, frac: f64le)
  // Returns `f16(nan_f64())`.
  nan_f16 :: proc() -> f16
  // Returns `f16be(nan_f64())`.
  nan_f16be :: proc() -> f16be
  // Returns `f16le(nan_f64())`.
  nan_f16le :: proc() -> f16le
  // Returns `f32(nan_f64())`.
  nan_f32 :: proc() -> f32
  // Returns `f32be(nan_f64())`.
  nan_f32be :: proc() -> f32be
  // Returns `f32le(nan_f64())`.
  nan_f32le :: proc() -> f32le
  // Returns `0h7ff80000_00000001`.
  nan_f64 :: proc() -> f64
  // Returns `f64be(nan_f64())`.
  nan_f64be :: proc() -> f64be
  // Returns `f64le(nan_f64())`.
  nan_f64le :: proc() -> f64le
  // Find a power-of-two capacity for the requested size. Check the representable range before allocating.
  next_power_of_two :: proc(x: int) -> int
  // Step one representable floating-point value toward the second operand.
  nextafter_f16 :: proc(x, y: f16) -> (r: f16)
  // Step one representable floating-point value toward the second operand.
  nextafter_f32 :: proc(x, y: f32) -> (r: f32)
  // Step one representable floating-point value toward the second operand.
  nextafter_f64 :: proc(x, y: f64) -> (r: f64)
  // Return a vector with unit length in the same direction. Check for zero length before normalizing.
  normalize_f16 :: proc(x: f16) -> (y: f16, exponent: int)
  // Return a vector with unit length in the same direction. Check for zero length before normalizing.
  normalize_f32 :: proc(x: f32) -> (y: f32, exponent: int)
  // Return a vector with unit length in the same direction. Check for zero length before normalizing.
  normalize_f64 :: proc(x: f64) -> (y: f64, exponent: int)
  // Raise ten or two respectively to the specified exponent.
  pow10_f16 :: proc(n: f16) -> f16
  // Raise ten or two respectively to the specified exponent.
  pow10_f32 :: proc(n: f32) -> f32
  // Raise ten or two respectively to the specified exponent.
  pow10_f64 :: proc(n: f64) -> f64
  // Raise ten or two respectively to the specified exponent.
  pow2_f16 :: proc(#any_int exp: int) -> (res: f16)
  // Raise ten or two respectively to the specified exponent.
  pow2_f32 :: proc(#any_int exp: int) -> (res: f32)
  // Raise ten or two respectively to the specified exponent.
  pow2_f64 :: proc(#any_int exp: int) -> (res: f64)
  // Raise the base to the supplied exponent.
  pow_f16 :: proc(x, power: f16) -> f16
  // Raise the base to the supplied exponent.
  pow_f32 :: proc(x, power: f32) -> f32
  // Raise the base to the supplied exponent.
  pow_f64 :: proc(x, power: f64) -> f64
  // Multiply the input elements together and return the accumulated product.
  prod :: proc(x: $T/[]$E) -> (res: E)
  // Remainder f64 for `math`. Usage: `math.remainder_f64(x, y)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/math.odin#L1307)
  remainder_f64 :: proc(x, y: f64) -> f64
  // Map a position between two input endpoints into the output interval. Use the clamped form to keep it within the output bounds.
  remap :: proc(old_value, old_min, old_max, new_min, new_max: $T) -> (x: T) where intrinsics.type_is_numeric(T), !intrinsics.type_is_array(T)
  // Map a position between two input endpoints into the output interval. Use the clamped form to keep it within the output bounds.
  remap_clamped :: proc(old_value, old_min, old_max, new_min, new_max: $T) -> (x: T) where intrinsics.type_is_numeric(T), !intrinsics.type_is_array(T)
  // Round the input to a nearest integer value.
  round_f16 :: proc(x: f16) -> f16
  // Round the input to a nearest integer value.
  round_f32 :: proc(x: f32) -> f32
  // Round the input to a nearest integer value.
  round_f64 :: proc(x: f64) -> f64
  // Compute the sine of the angle supplied in radians.
  sin_f16 :: proc(θ: f16) -> f16
  // Compute the sine of the angle supplied in radians.
  sin_f32 :: proc(θ: f32) -> f32
  // Compute the sine of the angle supplied in radians.
  sin_f64 :: proc(θ: f64) -> f64
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f16 :: proc(x: f16) -> (sin, cos: f16)
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f16be :: proc(x: f16be) -> (sin, cos: f16be)
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f16le :: proc(x: f16le) -> (sin, cos: f16le)
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f32 :: proc(x: f32) -> (sin, cos: f32)
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f32be :: proc(x: f32be) -> (sin, cos: f32be)
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f32le :: proc(x: f32le) -> (sin, cos: f32le)
  // Compute both the sine and cosine of a single angle in radians. Returns `_pure_sincos_f64(x)`.
  sincos_f64 :: proc(x: f64) -> (sin, cos: f64)
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f64be :: proc(x: f64be) -> (sin, cos: f64be)
  // Compute both the sine and cosine of a single angle in radians.
  sincos_f64le :: proc(x: f64le) -> (sin, cos: f64le)
  // Compute the hyperbolic sine.
  sinh :: proc(y: $T) -> T where intrinsics.type_is_float(T)
  // Interpolate smoothly between the endpoints while keeping values outside the interval clamped.
  smoothstep :: proc(edge0, edge1, x: $T) -> T where intrinsics.type_is_numeric(T), !intrinsics.type_is_array(T)
  // Compute the principal square root. A negative real input has no real square root.
  sqrt_f16 :: proc(x: f16) -> f16
  // Compute the principal square root. A negative real input has no real square root.
  sqrt_f32 :: proc(x: f32) -> f32
  // Compute the principal square root. A negative real input has no real square root.
  sqrt_f64 :: proc(x: f64) -> f64
  // Return zero below the edge and one at or above the edge.
  step :: proc(edge, x: $T) -> T where intrinsics.type_is_numeric(T), !intrinsics.type_is_array(T)
  // Add the elements of the input and return the accumulated total.
  sum :: proc(x: $T/[]$E) -> (res: E)
  // Compute the hyperbolic tangent.
  tanh :: proc(y: $T) -> T where intrinsics.type_is_float(T)
  // Discard the fractional part, rounding toward zero.
  trunc_f16 :: proc(x: f16) -> f16
  // Discard the fractional part, rounding toward zero.
  trunc_f32 :: proc(x: f32) -> f32
  // Discard the fractional part, rounding toward zero.
  trunc_f64 :: proc(x: f64) -> f64
  // Map the value back into the interval by repeating its width. The interval must have nonzero width.
  wrap :: proc(x, y: $T) -> T where intrinsics.type_is_numeric(T), intrinsics.type_is_float(T), !intrinsics.type_is_array(T)
