/// A 128-bit floating-point type (specifically, the “binary128” type defined in IEEE 754-2008).
impl f128 {

  /// Computes the absolute value of self.
  pub fn abs(self) -> f128 { unimplemented!() }

  /// Computes the arccosine of a number. Return value is in radians in the range [0, pi] or NaN if the number is outside the range [-1, 1].
  pub fn acos(self) -> f128 { unimplemented!() }

  /// Inverse hyperbolic cosine function.
  pub fn acosh(self) -> f128 { unimplemented!() }

  /// Use `f128::add(self, other: f128)` to obtain `f128`.
  pub fn add(self, other: f128) -> f128 { unimplemented!() }

  /// Use `f128::add_assign(&mut self, other: f128)` to obtain `()`.
  pub fn add_assign(&mut self, other: f128) -> () { unimplemented!() }

  /// Float addition that allows optimizations based on algebraic rules.
  pub fn algebraic_add(self, rhs: f128) -> f128 { unimplemented!() }

  /// Float division that allows optimizations based on algebraic rules.
  pub fn algebraic_div(self, rhs: f128) -> f128 { unimplemented!() }

  /// Float multiplication that allows optimizations based on algebraic rules.
  pub fn algebraic_mul(self, rhs: f128) -> f128 { unimplemented!() }

  /// Float remainder that allows optimizations based on algebraic rules.
  pub fn algebraic_rem(self, rhs: f128) -> f128 { unimplemented!() }

  /// Float subtraction that allows optimizations based on algebraic rules.
  pub fn algebraic_sub(self, rhs: f128) -> f128 { unimplemented!() }

  /// Computes the arcsine of a number. Return value is in radians in the range [-pi/2, pi/2] or NaN if the number is outside the range [-1, 1].
  pub fn asin(self) -> f128 { unimplemented!() }

  /// Inverse hyperbolic sine function.
  pub fn asinh(self) -> f128 { unimplemented!() }

  /// Computes the arctangent of a number. Return value is in radians in the range [-pi/2, pi/2];
  pub fn atan(self) -> f128 { unimplemented!() }

  /// Computes the four quadrant arctangent of self (y) and other (x) in radians.
  pub fn atan2(self, other: f128) -> f128 { unimplemented!() }

  /// Inverse hyperbolic tangent function.
  pub fn atanh(self) -> f128 { unimplemented!() }

  /// Use `f128::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `f128::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Converts to the target float type, rounding as defined in IEEE 754.
  pub fn cast(self) -> Fltwhere f128: FloatToFloat<Flt>, { unimplemented!() }

  /// Returns the cube root of a number.
  pub fn cbrt(self) -> f128 { unimplemented!() }

  /// Returns the smallest integer greater than or equal to self.
  pub fn ceil(self) -> f128 { unimplemented!() }

  /// Restrict a value to a certain interval unless it is NaN.
  pub fn clamp(self, min: f128, max: f128) -> f128 { unimplemented!() }

  /// Clamps this number to a symmetric range centered around zero.
  pub fn clamp_magnitude(self, limit: f128) -> f128 { unimplemented!() }

  /// Restrict a value to a certain range, unless it is NaN.
  pub fn clamp_to(self, range: R) -> f128where R: ClampBounds<f128>, { unimplemented!() }

  /// Returns the floating point category of the number. If only one property is going to be tested, it is generally faster to use the specific predicate instead.
  pub fn classify(self) -> FpCategory { unimplemented!() }

  /// Use `f128::clone(&self)` to obtain `f128`.
  pub fn clone(&self) -> f128 { unimplemented!() }

  /// Use `f128::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `f128::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `f128::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns a number composed of the magnitude of self and the sign of sign.
  pub fn copysign(self, sign: f128) -> f128 { unimplemented!() }

  /// Computes the cosine of a number (in radians).
  pub fn cos(self) -> f128 { unimplemented!() }

  /// Hyperbolic cosine function.
  pub fn cosh(self) -> f128 { unimplemented!() }

  /// Returns the default value of 0.0
  pub fn default() -> f128 { unimplemented!() }

  /// Use `f128::div(self, other: f128)` to obtain `f128`.
  pub fn div(self, other: f128) -> f128 { unimplemented!() }

  /// Use `f128::div_assign(&mut self, other: f128)` to obtain `()`.
  pub fn div_assign(&mut self, other: f128) -> () { unimplemented!() }

  /// Calculates Euclidean division, the matching method for rem_euclid.
  pub fn div_euclid(self, rhs: f128) -> f128 { unimplemented!() }

  /// Use `f128::eq(&self, other: &f128)` to obtain `bool`.
  pub fn eq(&self, other: &f128) -> bool { unimplemented!() }

  /// Error function.
  pub fn erf(self) -> f128 { unimplemented!() }

  /// Complementary error function.
  pub fn erfc(self) -> f128 { unimplemented!() }

  /// Returns e^(self), (the exponential function).
  pub fn exp(self) -> f128 { unimplemented!() }

  /// Returns 2^(self).
  pub fn exp2(self) -> f128 { unimplemented!() }

  /// Returns e^(self) - 1 in a way that is accurate even if the number is close to zero.
  pub fn exp_m1(self) -> f128 { unimplemented!() }

  /// Returns the largest integer less than or equal to self.
  pub fn floor(self) -> f128 { unimplemented!() }

  /// Use `f128::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the fractional part of self.
  pub fn fract(self) -> f128 { unimplemented!() }

  /// Converts a bool to f128 losslessly. The resulting value is positive 0.0 for false and 1.0 for true values.
  pub fn from(small: bool) -> f128 { unimplemented!() }

  /// Creates a floating point value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: [u8; 16]) -> f128 { unimplemented!() }

  /// Raw transmutation from u128.
  pub fn from_bits(v: u128) -> f128 { unimplemented!() }

  /// Creates a floating point value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: [u8; 16]) -> f128 { unimplemented!() }

  /// Creates a floating point value from its representation as a byte array in native endian.
  pub fn from_ne_bytes(bytes: [u8; 16]) -> f128 { unimplemented!() }

  /// Gamma function.
  pub fn gamma(self) -> f128 { unimplemented!() }

  /// Use `f128::ge(&self, other: &f128)` to obtain `bool`.
  pub fn ge(&self, other: &f128) -> bool { unimplemented!() }

  /// Use `f128::gt(&self, other: &f128)` to obtain `bool`.
  pub fn gt(&self, other: &f128) -> bool { unimplemented!() }

  /// Compute the distance between the origin and a point (x, y) on the Euclidean plane. Equivalently, compute the length of the hypotenuse of a right-angle triangle with other sides having length x.abs() and y.abs().
  pub fn hypot(self, other: f128) -> f128 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if this number is neither infinite nor NaN.
  pub fn is_finite(self) -> bool { unimplemented!() }

  /// Returns true if this value is positive infinity or negative infinity, and false otherwise.
  pub fn is_infinite(self) -> bool { unimplemented!() }

  /// Returns true if this value is NaN.
  pub fn is_nan(self) -> bool { unimplemented!() }

  /// Returns true if the number is neither zero, infinite, subnormal, or NaN.
  pub fn is_normal(self) -> bool { unimplemented!() }

  /// Returns true if self has a negative sign, including -0.0, NaNs with negative sign bit and negative infinity.
  pub fn is_sign_negative(self) -> bool { unimplemented!() }

  /// Returns true if self has a positive sign, including +0.0, NaNs with positive sign bit and positive infinity.
  pub fn is_sign_positive(self) -> bool { unimplemented!() }

  /// Returns true if the number is subnormal.
  pub fn is_subnormal(self) -> bool { unimplemented!() }

  /// Use `f128::le(&self, other: &f128)` to obtain `bool`.
  pub fn le(&self, other: &f128) -> bool { unimplemented!() }

  /// Returns the natural logarithm of the number.
  pub fn ln(self) -> f128 { unimplemented!() }

  /// Returns ln(1+n) (natural logarithm) more accurately than if the operations were performed separately.
  pub fn ln_1p(self) -> f128 { unimplemented!() }

  /// Natural logarithm of the absolute value of the gamma function
  pub fn ln_gamma(self) -> (f128, i32) { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base.
  pub fn log(self, base: f128) -> f128 { unimplemented!() }

  /// Returns the base 10 logarithm of the number.
  pub fn log10(self) -> f128 { unimplemented!() }

  /// Returns the base 2 logarithm of the number.
  pub fn log2(self) -> f128 { unimplemented!() }

  /// Use `f128::lt(&self, other: &f128)` to obtain `bool`.
  pub fn lt(&self, other: &f128) -> bool { unimplemented!() }

  /// Returns the maximum of the two numbers, ignoring NaN.
  pub fn max(self, other: f128) -> f128 { unimplemented!() }

  /// Returns the maximum of the two numbers, propagating NaN.
  pub fn maximum(self, other: f128) -> f128 { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, other: f128) -> f128 { unimplemented!() }

  /// Returns the minimum of the two numbers, ignoring NaN.
  pub fn min(self, other: f128) -> f128 { unimplemented!() }

  /// Returns the minimum of the two numbers, propagating NaN.
  pub fn minimum(self, other: f128) -> f128 { unimplemented!() }

  /// Use `f128::mul(self, other: f128)` to obtain `f128`.
  pub fn mul(self, other: f128) -> f128 { unimplemented!() }

  /// Fused multiply-add. Computes (self * a) + b with only one rounding error, yielding a more accurate result than an unfused multiply-add.
  pub fn mul_add(self, a: f128, b: f128) -> f128 { unimplemented!() }

  /// Use `f128::mul_assign(&mut self, other: f128)` to obtain `()`.
  pub fn mul_assign(&mut self, other: f128) -> () { unimplemented!() }

  /// Returns self if the value is not NaN, otherwise returns replacement if self is NaN.
  pub fn nan_to(self, replacement: f128) -> f128 { unimplemented!() }

  /// Use `f128::ne(&self, other: &f128)` to obtain `bool`.
  pub fn ne(&self, other: &f128) -> bool { unimplemented!() }

  /// Use `f128::neg(self)` to obtain `f128`.
  pub fn neg(self) -> f128 { unimplemented!() }

  /// Returns the greatest number less than self.
  pub fn next_down(self) -> f128 { unimplemented!() }

  /// Returns the least number greater than self.
  pub fn next_up(self) -> f128 { unimplemented!() }

  /// Use `f128::partial_cmp(&self, other: &f128)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &f128) -> Option<Ordering> { unimplemented!() }

  /// Raises a number to a floating point power.
  pub fn powf(self, n: f128) -> f128 { unimplemented!() }

  /// Raises a number to an integer power.
  pub fn powi(self, n: i32) -> f128 { unimplemented!() }

  /// Use `f128::product(iter: I)` to obtain `f128where I: Iterator<Item = f128>,`.
  pub fn product(iter: I) -> f128where I: Iterator<Item = f128>, { unimplemented!() }

  /// Takes the reciprocal (inverse) of a number, 1/x.
  pub fn recip(self) -> f128 { unimplemented!() }

  /// Use `f128::rem(self, other: f128)` to obtain `f128`.
  pub fn rem(self, other: f128) -> f128 { unimplemented!() }

  /// Use `f128::rem_assign(&mut self, other: f128)` to obtain `()`.
  pub fn rem_assign(&mut self, other: f128) -> () { unimplemented!() }

  /// Calculates the least nonnegative remainder of self when divided by rhs.
  pub fn rem_euclid(self, rhs: f128) -> f128 { unimplemented!() }

  /// Returns the nearest integer to self. If a value is half-way between two integers, round away from 0.0.
  pub fn round(self) -> f128 { unimplemented!() }

  /// Returns the nearest integer to a number. Rounds half-way cases to the number with an even least significant digit.
  pub fn round_ties_even(self) -> f128 { unimplemented!() }

  /// Returns a number that represents the sign of self.
  pub fn signum(self) -> f128 { unimplemented!() }

  /// Computes the sine of a number (in radians).
  pub fn sin(self) -> f128 { unimplemented!() }

  /// Simultaneously computes the sine and cosine of the number, x. Returns (sin(x), cos(x)).
  pub fn sin_cos(self) -> (f128, f128) { unimplemented!() }

  /// Hyperbolic sine function.
  pub fn sinh(self) -> f128 { unimplemented!() }

  /// Returns the square root of a number.
  pub fn sqrt(self) -> f128 { unimplemented!() }

  /// Use `f128::sub(self, other: f128)` to obtain `f128`.
  pub fn sub(self, other: f128) -> f128 { unimplemented!() }

  /// Use `f128::sub_assign(&mut self, other: f128)` to obtain `()`.
  pub fn sub_assign(&mut self, other: f128) -> () { unimplemented!() }

  /// Use `f128::sum(iter: I)` to obtain `f128where I: Iterator<Item = f128>,`.
  pub fn sum(iter: I) -> f128where I: Iterator<Item = f128>, { unimplemented!() }

  /// Computes the tangent of a number (in radians).
  pub fn tan(self) -> f128 { unimplemented!() }

  /// Hyperbolic tangent function.
  pub fn tanh(self) -> f128 { unimplemented!() }

  /// Returns the memory representation of this floating point number as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> [u8 { unimplemented!() }

  /// Raw transmutation to u128.
  pub fn to_bits(self) -> u128 { unimplemented!() }

  /// Converts radians to degrees.
  pub fn to_degrees(self) -> f128 { unimplemented!() }

  /// Rounds toward zero and converts to any primitive integer type, returning None if the value is NaN, infinite, or does not fit in the target type.
  pub fn to_int_checked(self) -> Option<Int>where f128: FloatToInt<Int>, { unimplemented!() }

  /// Rounds toward zero and converts to any primitive integer type, saturating at the type’s boundaries and mapping NaN to zero.
  pub fn to_int_saturating(self) -> Intwhere f128: FloatToInt<Int>, { unimplemented!() }

  /// Rounds toward zero and converts to any primitive integer type.
  pub fn to_int_strict(self) -> Intwhere f128: FloatToInt<Int>, { unimplemented!() }

  /// Rounds toward zero and converts to any primitive integer type, assuming that the value is finite and fits in that type.
  pub fn to_int_unchecked(self) -> Intwhere f128: FloatToInt<Int>, { unimplemented!() }

  /// Returns the memory representation of this floating point number as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> [u8 { unimplemented!() }

  /// Returns the memory representation of this floating point number as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> [u8 { unimplemented!() }

  /// Use `f128::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Converts degrees to radians.
  pub fn to_radians(self) -> f128 { unimplemented!() }

  /// Returns the ordering between self and other.
  pub fn total_cmp(&self, other: &f128) -> Ordering { unimplemented!() }

  /// Returns the integer part of self. This means that non-integer numbers are always truncated towards zero.
  pub fn trunc(self) -> f128 { unimplemented!() }

  /// Use `f128::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `f128::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `f128::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
