/// The 128-bit signed integer type.
impl i128 {

  /// Computes the absolute value of self.
  pub fn abs(self) -> i128 { unimplemented!() }

  /// Computes the absolute difference between self and other.
  pub fn abs_diff(self, other: i128) -> u128 { unimplemented!() }

  /// Use `i128::add(self, other: i128)` to obtain `i128`.
  pub fn add(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::add_assign(&mut self, other: i128)` to obtain `()`.
  pub fn add_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Use `i128::backward(start: i128, n: usize)` to obtain `i128`.
  pub fn backward(start: i128, n: usize) -> i128 { unimplemented!() }

  /// Use `i128::backward_checked(start: i128, n: usize)` to obtain `Option<i128>`.
  pub fn backward_checked(start: i128, n: usize) -> Option<i128> { unimplemented!() }

  /// Use `i128::backward_overflowing(start: i128, n: usize)` to obtain `(i128, bool)`.
  pub fn backward_overflowing(start: i128, n: usize) -> (i128, bool) { unimplemented!() }

  /// Use `i128::backward_unchecked(start: i128, n: usize)` to obtain `i128`.
  pub fn backward_unchecked(start: i128, n: usize) -> i128 { unimplemented!() }

  /// Use `i128::bitand(self, rhs: i128)` to obtain `i128`.
  pub fn bitand(self, rhs: i128) -> i128 { unimplemented!() }

  /// Use `i128::bitand_assign(&mut self, other: i128)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Use `i128::bitor(self, rhs: i128)` to obtain `i128`.
  pub fn bitor(self, rhs: i128) -> i128 { unimplemented!() }

  /// Use `i128::bitor_assign(&mut self, other: i128)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Use `i128::bitxor(self, other: i128)` to obtain `i128`.
  pub fn bitxor(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::bitxor_assign(&mut self, other: i128)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Use `i128::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `i128::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calculates self − rhs − borrow and checks for overflow.
  pub fn borrowing_sub(self, rhs: i128, borrow: bool) -> (i128, bool) { unimplemented!() }

  /// Calculates self + rhs + carry and checks for overflow.
  pub fn carrying_add(self, rhs: i128, carry: bool) -> (i128, bool) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry without the possibility to overflow.
  pub fn carrying_mul(self, rhs: i128, carry: i128) -> (u128, i128) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry + add without the possibility to overflow.
  pub fn carrying_mul_add( self, rhs: i128, carry: i128, add: i128, ) -> (u128, i128) { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as an unsigned integer of the same size.
  pub fn cast_unsigned(self) -> u128 { unimplemented!() }

  /// Checked absolute value. Computes self.abs(), returning None if self == MIN.
  pub fn checked_abs(self) -> Option<i128> { unimplemented!() }

  /// Checked integer addition. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked addition with an unsigned integer. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add_unsigned(self, rhs: u128) -> Option<i128> { unimplemented!() }

  /// Converts self to the target integer type, returning None if the value is not representable by the target type.
  pub fn checked_cast(self) -> Option<T>where T: CheckedCastFromInt<i128>, { unimplemented!() }

  /// Use `i128::checked_cast_from(value: i8)` to obtain `Option<i128>`.
  pub fn checked_cast_from(value: i8) -> Option<i128> { unimplemented!() }

  /// Checked conversion of self to an unsigned integer of the same size, returning None if self is negative.
  pub fn checked_cast_unsigned(self) -> Option<u128> { unimplemented!() }

  /// Checked integer division. Computes self / rhs, returning None if rhs == 0 or the division results in overflow.
  pub fn checked_div(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked Euclidean division. Computes self.div_euclid(rhs), returning None if rhs == 0 or the division results in overflow.
  pub fn checked_div_euclid(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked integer division without remainder. Computes self / rhs, returning None if rhs == 0, the division results in overflow, or self % rhs != 0.
  pub fn checked_div_exact(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn checked_ilog(self, base: i128) -> Option<u32> { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn checked_ilog10(self) -> Option<u32> { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn checked_ilog2(self) -> Option<u32> { unimplemented!() }

  /// Returns the integer square root of the number, rounded down.
  pub fn checked_isqrt(self) -> Option<i128> { unimplemented!() }

  /// Checked integer multiplication. Computes self * rhs, returning None if overflow occurred.
  pub fn checked_mul(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked negation. Computes -self, returning None if self == MIN.
  pub fn checked_neg(self) -> Option<i128> { unimplemented!() }

  /// If rhs is positive, calculates the smallest value greater than or equal to self that is a multiple of rhs. If rhs is negative, calculates the largest value less than or equal to self that is a multiple of rhs. Returns None if rhs is zero or the operation would result in overflow.
  pub fn checked_next_multiple_of(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked exponentiation. Computes self.pow(exp), returning None if overflow occurred.
  pub fn checked_pow(self, exp: u32) -> Option<i128> { unimplemented!() }

  /// Checked integer remainder. Computes self % rhs, returning None if rhs == 0 or the division results in overflow.
  pub fn checked_rem(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked Euclidean remainder. Computes self.rem_euclid(rhs), returning None if rhs == 0 or the division results in overflow.
  pub fn checked_rem_euclid(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked shift left. Computes self << rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shl(self, rhs: u32) -> Option<i128> { unimplemented!() }

  /// Checked shift right. Computes self >> rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shr(self, rhs: u32) -> Option<i128> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Checked subtraction with an unsigned integer. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub_unsigned(self, rhs: u128) -> Option<i128> { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, returning None if the value is outside the bounds of the smaller type.
  pub fn checked_truncate(self) -> Option<Target>where i128: TruncateTarget<Target>, { unimplemented!() }

  /// Use `i128::clamp(self, min: i128, max: i128)` to obtain `i128`.
  pub fn clamp(self, min: i128, max: i128) -> i128 { unimplemented!() }

  /// Clamps this number to a symmetric range centred around zero.
  pub fn clamp_magnitude(self, limit: u128) -> i128 { unimplemented!() }

  /// Use `i128::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `i128::clone(&self)` to obtain `i128`.
  pub fn clone(&self) -> i128 { unimplemented!() }

  /// Use `i128::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `i128::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `i128::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `i128::cmp(&self, other: &i128)` to obtain `Ordering`.
  pub fn cmp(&self, other: &i128) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Returns the default value of 0
  pub fn default() -> i128 { unimplemented!() }

  /// Use `i128::disjoint_bitor(self, other: i128)` to obtain `i128`.
  pub fn disjoint_bitor(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::div(self, other: i128)` to obtain `i128`.
  pub fn div(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::div_assign(&mut self, other: i128)` to obtain `()`.
  pub fn div_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards positive infinity.
  pub fn div_ceil(self, rhs: i128) -> i128 { unimplemented!() }

  /// Calculates the quotient of Euclidean division of self by rhs.
  pub fn div_euclid(self, rhs: i128) -> i128 { unimplemented!() }

  /// Integer division without remainder. Computes self / rhs, returning None if self % rhs != 0.
  pub fn div_exact(self, rhs: i128) -> Option<i128> { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards negative infinity.
  pub fn div_floor(self, rhs: i128) -> i128 { unimplemented!() }

  /// Use `i128::eq(&self, other: &i128)` to obtain `bool`.
  pub fn eq(&self, other: &i128) -> bool { unimplemented!() }

  /// Format signed integers in the two’s-complement form.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Formats this integer as a signed decimal number, using the memory pointed to by buf as storage for the returned string slice.
  pub fn format_into(self, buf: &mut NumBuffer<i128>) -> &str { unimplemented!() }

  /// Use `i128::forward(start: i128, n: usize)` to obtain `i128`.
  pub fn forward(start: i128, n: usize) -> i128 { unimplemented!() }

  /// Use `i128::forward_checked(start: i128, n: usize)` to obtain `Option<i128>`.
  pub fn forward_checked(start: i128, n: usize) -> Option<i128> { unimplemented!() }

  /// Use `i128::forward_overflowing(start: i128, n: usize)` to obtain `(i128, bool)`.
  pub fn forward_overflowing(start: i128, n: usize) -> (i128, bool) { unimplemented!() }

  /// Use `i128::forward_unchecked(start: i128, n: usize)` to obtain `i128`.
  pub fn forward_unchecked(start: i128, n: usize) -> i128 { unimplemented!() }

  /// Converts from bool to i128 , by turning false into 0 and true into 1.
  pub fn from(b: bool) -> i128 { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with decimal digits.
  pub fn from_ascii_bytes(src: T) -> Result<i128, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with digits in a given base.
  pub fn from_ascii_bytes_radix( src: T, radix: u32, ) -> Result<i128, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: i128) -> i128 { unimplemented!() }

  /// Creates an integer value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: [u8; 16]) -> i128 { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: i128) -> i128 { unimplemented!() }

  /// Creates an integer value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: [u8; 16]) -> i128 { unimplemented!() }

  /// Creates an integer value from its memory representation as a byte array in native endianness.
  pub fn from_ne_bytes(bytes: [u8; 16]) -> i128 { unimplemented!() }

  /// Parses an integer from a string slice with decimal digits.
  pub fn from_str(src: &str) -> Result<i128, ParseIntError> { unimplemented!() }

  /// Parses an integer from a string slice with digits in a given base.
  pub fn from_str_radix( src: &str, radix: u32, ) -> Result<i128, ParseIntError> { unimplemented!() }

  /// Use `i128::ge(&self, other: &i128)` to obtain `bool`.
  pub fn ge(&self, other: &i128) -> bool { unimplemented!() }

  /// Use `i128::gt(&self, other: &i128)` to obtain `bool`.
  pub fn gt(&self, other: &i128) -> bool { unimplemented!() }

  /// Use `i128::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `i128::hash_slice(data: &[i128], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[i128], state: &mut H) -> () { unimplemented!() }

  /// Returns the index of the highest bit set to one in self, or None if self is 0.
  pub fn highest_one(self) -> Option<u32> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn ilog(self, base: i128) -> u32 { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn ilog10(self) -> u32 { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn ilog2(self) -> u32 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if self is negative and false if the number is zero or positive.
  pub fn is_negative(self) -> bool { unimplemented!() }

  /// Returns true if self is positive and false if the number is zero or negative.
  pub fn is_positive(self) -> bool { unimplemented!() }

  /// Returns self with only the most significant bit set, or 0 if the input is 0.
  pub fn isolate_highest_one(self) -> i128 { unimplemented!() }

  /// Returns self with only the least significant bit set, or 0 if the input is 0.
  pub fn isolate_lowest_one(self) -> i128 { unimplemented!() }

  /// Returns the integer square root of the number, rounded down.
  pub fn isqrt(self) -> i128 { unimplemented!() }

  /// Use `i128::le(&self, other: &i128)` to obtain `bool`.
  pub fn le(&self, other: &i128) -> bool { unimplemented!() }

  /// Returns the number of leading ones in the binary representation of self.
  pub fn leading_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Returns the index of the lowest bit set to one in self, or None if self is 0.
  pub fn lowest_one(self) -> Option<u32> { unimplemented!() }

  /// Use `i128::lt(&self, other: &i128)` to obtain `bool`.
  pub fn lt(&self, other: &i128) -> bool { unimplemented!() }

  /// Use `i128::max(self, other: i128)` to obtain `i128`.
  pub fn max(self, other: i128) -> i128 { unimplemented!() }

  /// New code should prefer to use i128::MAX instead.
  pub fn max_value() -> i128 { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, rhs: i128) -> i128 { unimplemented!() }

  /// Use `i128::min(self, other: i128)` to obtain `i128`.
  pub fn min(self, other: i128) -> i128 { unimplemented!() }

  /// New code should prefer to use i128::MIN instead.
  pub fn min_value() -> i128 { unimplemented!() }

  /// Use `i128::mul(self, other: i128)` to obtain `i128`.
  pub fn mul(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::mul_assign(&mut self, other: i128)` to obtain `()`.
  pub fn mul_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Use `i128::ne(&self, other: &i128)` to obtain `bool`.
  pub fn ne(&self, other: &i128) -> bool { unimplemented!() }

  /// Use `i128::neg(self)` to obtain `i128`.
  pub fn neg(self) -> i128 { unimplemented!() }

  /// If rhs is positive, calculates the smallest value greater than or equal to self that is a multiple of rhs. If rhs is negative, calculates the largest value less than or equal to self that is a multiple of rhs.
  pub fn next_multiple_of(self, rhs: i128) -> i128 { unimplemented!() }

  /// Use `i128::not(self)` to obtain `i128`.
  pub fn not(self) -> i128 { unimplemented!() }

  /// Computes the absolute value of self.
  pub fn overflowing_abs(self) -> (i128, bool) { unimplemented!() }

  /// Calculates self + rhs.
  pub fn overflowing_add(self, rhs: i128) -> (i128, bool) { unimplemented!() }

  /// Calculates self + rhs with an unsigned rhs.
  pub fn overflowing_add_unsigned(self, rhs: u128) -> (i128, bool) { unimplemented!() }

  /// Calculates the divisor when self is divided by rhs.
  pub fn overflowing_div(self, rhs: i128) -> (i128, bool) { unimplemented!() }

  /// Calculates the quotient of Euclidean division self.div_euclid(rhs).
  pub fn overflowing_div_euclid(self, rhs: i128) -> (i128, bool) { unimplemented!() }

  /// Calculates the multiplication of self and rhs.
  pub fn overflowing_mul(self, rhs: i128) -> (i128, bool) { unimplemented!() }

  /// Negates self, overflowing if this is equal to the minimum value.
  pub fn overflowing_neg(self) -> (i128, bool) { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn overflowing_pow(self, exp: u32) -> (i128, bool) { unimplemented!() }

  /// Calculates the remainder when self is divided by rhs.
  pub fn overflowing_rem(self, rhs: i128) -> (i128, bool) { unimplemented!() }

  /// Overflowing Euclidean remainder. Calculates self.rem_euclid(rhs).
  pub fn overflowing_rem_euclid(self, rhs: i128) -> (i128, bool) { unimplemented!() }

  /// Shifts self left by rhs bits.
  pub fn overflowing_shl(self, rhs: u32) -> (i128, bool) { unimplemented!() }

  /// Shifts self right by rhs bits.
  pub fn overflowing_shr(self, rhs: u32) -> (i128, bool) { unimplemented!() }

  /// Calculates self - rhs.
  pub fn overflowing_sub(self, rhs: i128) -> (i128, bool) { unimplemented!() }

  /// Calculates self - rhs with an unsigned rhs.
  pub fn overflowing_sub_unsigned(self, rhs: u128) -> (i128, bool) { unimplemented!() }

  /// Use `i128::partial_cmp(&self, other: &i128)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &i128) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> i128 { unimplemented!() }

  /// Use `i128::product(iter: I)` to obtain `i128where I: Iterator<Item = i128>,`.
  pub fn product(iter: I) -> i128where I: Iterator<Item = i128>, { unimplemented!() }

  /// Use `i128::rem(self, other: i128)` to obtain `i128`.
  pub fn rem(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::rem_assign(&mut self, other: i128)` to obtain `()`.
  pub fn rem_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Calculates the least nonnegative remainder of self when divided by rhs.
  pub fn rem_euclid(self, rhs: i128) -> i128 { unimplemented!() }

  /// Reverses the order of bits in the integer. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> i128 { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> i128 { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> i128 { unimplemented!() }

  /// Use `i128::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `i128`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> i128 { unimplemented!() }

  /// Saturating absolute value. Computes self.abs(), returning MAX if self == MIN instead of overflowing.
  pub fn saturating_abs(self) -> i128 { unimplemented!() }

  /// Saturating integer addition. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add(self, rhs: i128) -> i128 { unimplemented!() }

  /// Saturating addition with an unsigned integer. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add_unsigned(self, rhs: u128) -> i128 { unimplemented!() }

  /// Converts self to the target integer type, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_cast(self) -> Twhere T: BoundedCastFromInt<i128>, { unimplemented!() }

  /// Use `i128::saturating_cast_from(value: i8)` to obtain `i128`.
  pub fn saturating_cast_from(value: i8) -> i128 { unimplemented!() }

  /// Saturating conversion of self to an unsigned integer of the same size.
  pub fn saturating_cast_unsigned(self) -> u128 { unimplemented!() }

  /// Saturating integer division. Computes self / rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_div(self, rhs: i128) -> i128 { unimplemented!() }

  /// Saturating integer multiplication. Computes self * rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_mul(self, rhs: i128) -> i128 { unimplemented!() }

  /// Saturating integer negation. Computes -self, returning MAX if self == MIN instead of overflowing.
  pub fn saturating_neg(self) -> i128 { unimplemented!() }

  /// Saturating integer exponentiation. Computes self.pow(exp), saturating at the numeric bounds instead of overflowing.
  pub fn saturating_pow(self, exp: u32) -> i128 { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub(self, rhs: i128) -> i128 { unimplemented!() }

  /// Saturating subtraction with an unsigned integer. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub_unsigned(self, rhs: u128) -> i128 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, saturating at numeric bounds instead of truncating.
  pub fn saturating_truncate(self) -> Targetwhere i128: TruncateTarget<Target>, { unimplemented!() }

  /// Use `i128::shl(self, other: i128)` to obtain `i128`.
  pub fn shl(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::shl_assign(&mut self, other: i128)` to obtain `()`.
  pub fn shl_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Exact shift left. Computes self << rhs as long as it can be reversed losslessly.
  pub fn shl_exact(self, rhs: u32) -> Option<i128> { unimplemented!() }

  /// Use `i128::shr(self, other: i128)` to obtain `i128`.
  pub fn shr(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::shr_assign(&mut self, other: i128)` to obtain `()`.
  pub fn shr_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Exact shift right. Computes self >> rhs as long as it can be reversed losslessly.
  pub fn shr_exact(self, rhs: u32) -> Option<i128> { unimplemented!() }

  /// Returns a number representing sign of self.
  pub fn signum(self) -> i128 { unimplemented!() }

  /// Use `i128::steps_between(start: &i128, end: &i128)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(start: &i128, end: &i128) -> (usize, Option<usize>) { unimplemented!() }

  /// Strict absolute value. Computes self.abs(), panicking if self == MIN.
  pub fn strict_abs(self) -> i128 { unimplemented!() }

  /// Strict integer addition. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add(self, rhs: i128) -> i128 { unimplemented!() }

  /// Strict addition with an unsigned integer. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add_unsigned(self, rhs: u128) -> i128 { unimplemented!() }

  /// Converts self to the target integer type, panicking if the value is not representable by the target type.
  pub fn strict_cast(self) -> Twhere T: CheckedCastFromInt<i128>, { unimplemented!() }

  /// Use `i128::strict_cast_from(value: i8)` to obtain `i128`.
  pub fn strict_cast_from(value: i8) -> i128 { unimplemented!() }

  /// Strict conversion of self to an unsigned integer of the same size, which panics if self is negative.
  pub fn strict_cast_unsigned(self) -> u128 { unimplemented!() }

  /// Strict integer division. Computes self / rhs, panicking if overflow occurred.
  pub fn strict_div(self, rhs: i128) -> i128 { unimplemented!() }

  /// Strict Euclidean division. Computes self.div_euclid(rhs), panicking if overflow occurred.
  pub fn strict_div_euclid(self, rhs: i128) -> i128 { unimplemented!() }

  /// Strict integer multiplication. Computes self * rhs, panicking if overflow occurred.
  pub fn strict_mul(self, rhs: i128) -> i128 { unimplemented!() }

  /// Strict negation. Computes -self, panicking if self == MIN.
  pub fn strict_neg(self) -> i128 { unimplemented!() }

  /// Strict exponentiation. Computes self.pow(exp), panicking if overflow occurred.
  pub fn strict_pow(self, exp: u32) -> i128 { unimplemented!() }

  /// Strict integer remainder. Computes self % rhs, panicking if the division results in overflow.
  pub fn strict_rem(self, rhs: i128) -> i128 { unimplemented!() }

  /// Strict Euclidean remainder. Computes self.rem_euclid(rhs), panicking if the division results in overflow.
  pub fn strict_rem_euclid(self, rhs: i128) -> i128 { unimplemented!() }

  /// Strict shift left. Computes self << rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shl(self, rhs: u32) -> i128 { unimplemented!() }

  /// Strict shift right. Computes self >> rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shr(self, rhs: u32) -> i128 { unimplemented!() }

  /// Strict integer subtraction. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub(self, rhs: i128) -> i128 { unimplemented!() }

  /// Strict subtraction with an unsigned integer. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub_unsigned(self, rhs: u128) -> i128 { unimplemented!() }

  /// Use `i128::sub(self, other: i128)` to obtain `i128`.
  pub fn sub(self, other: i128) -> i128 { unimplemented!() }

  /// Use `i128::sub_assign(&mut self, other: i128)` to obtain `()`.
  pub fn sub_assign(&mut self, other: i128) -> () { unimplemented!() }

  /// Use `i128::sum(iter: I)` to obtain `i128where I: Iterator<Item = i128>,`.
  pub fn sum(iter: I) -> i128where I: Iterator<Item = i128>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> i128 { unimplemented!() }

  /// Swaps bytes of self on little endian targets.
  pub fn to_be(self) -> i128 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> [u8 { unimplemented!() }

  /// Swaps bytes of self on big endian targets.
  pub fn to_le(self) -> i128 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> [u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> [u8 { unimplemented!() }

  /// Use `i128::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `i128::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing ones in the binary representation of self.
  pub fn trailing_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, preserving the least significant bits.
  pub fn truncate(self) -> Targetwhere i128: TruncateTarget<Target>, { unimplemented!() }

  /// Tries to create a bool from an integer type. Returns an error if the integer is not 0 or 1.
  pub fn try_from(i: i128) -> Result<bool, <bool as TryFrom<i128>>::Error> { unimplemented!() }

  /// Use `i128::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `i128::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Unbounded shift left. Computes self << rhs, without bounding the value of rhs.
  pub fn unbounded_shl(self, rhs: u32) -> i128 { unimplemented!() }

  /// Unbounded shift right. Computes self >> rhs, without bounding the value of rhs.
  pub fn unbounded_shr(self, rhs: u32) -> i128 { unimplemented!() }

  /// Unchecked integer addition. Computes self + rhs, assuming overflow cannot occur.
  pub fn unchecked_add(self, rhs: i128) -> i128 { unimplemented!() }

  /// Converts self to the target integer type, assuming the value is representable by the target type.
  pub fn unchecked_cast(self) -> Twhere T: CheckedCastFromInt<i128>, { unimplemented!() }

  /// Use `i128::unchecked_cast_from(value: i8)` to obtain `i128`.
  pub fn unchecked_cast_from(value: i8) -> i128 { unimplemented!() }

  /// Unchecked integer division without remainder. Computes self / rhs.
  pub fn unchecked_div_exact(self, rhs: i128) -> i128 { unimplemented!() }

  /// Unchecked integer multiplication. Computes self * rhs, assuming overflow cannot occur.
  pub fn unchecked_mul(self, rhs: i128) -> i128 { unimplemented!() }

  /// Unchecked negation. Computes -self, assuming overflow cannot occur.
  pub fn unchecked_neg(self) -> i128 { unimplemented!() }

  /// Unchecked shift left. Computes self << rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shl(self, rhs: u32) -> i128 { unimplemented!() }

  /// Unchecked exact shift left. Computes self << rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than i128::BITS.
  pub fn unchecked_shl_exact(self, rhs: u32) -> i128 { unimplemented!() }

  /// Unchecked shift right. Computes self >> rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shr(self, rhs: u32) -> i128 { unimplemented!() }

  /// Unchecked exact shift right. Computes self >> rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than i128::BITS.
  pub fn unchecked_shr_exact(self, rhs: u32) -> i128 { unimplemented!() }

  /// Unchecked integer subtraction. Computes self - rhs, assuming overflow cannot occur.
  pub fn unchecked_sub(self, rhs: i128) -> i128 { unimplemented!() }

  /// Computes the absolute value of self without any wrapping or panicking.
  pub fn unsigned_abs(self) -> u128 { unimplemented!() }

  /// Widen to an integer of the same size or larger, preserving its value.
  pub fn widen(self) -> Targetwhere i128: WidenTarget<Target>, { unimplemented!() }

  /// Wrapping (modular) absolute value. Computes self.abs(), wrapping around at the boundary of the type.
  pub fn wrapping_abs(self) -> i128 { unimplemented!() }

  /// Wrapping (modular) addition. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add(self, rhs: i128) -> i128 { unimplemented!() }

  /// Wrapping (modular) addition with an unsigned integer. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add_unsigned(self, rhs: u128) -> i128 { unimplemented!() }

  /// Converts self to the target integer type, wrapping around at the boundary of the target type.
  pub fn wrapping_cast(self) -> Twhere T: BoundedCastFromInt<i128>, { unimplemented!() }

  /// Use `i128::wrapping_cast_from(value: i8)` to obtain `i128`.
  pub fn wrapping_cast_from(value: i8) -> i128 { unimplemented!() }

  /// Wrapping (modular) division. Computes self / rhs, wrapping around at the boundary of the type.
  pub fn wrapping_div(self, rhs: i128) -> i128 { unimplemented!() }

  /// Wrapping Euclidean division. Computes self.div_euclid(rhs), wrapping around at the boundary of the type.
  pub fn wrapping_div_euclid(self, rhs: i128) -> i128 { unimplemented!() }

  /// Wrapping (modular) multiplication. Computes self * rhs, wrapping around at the boundary of the type.
  pub fn wrapping_mul(self, rhs: i128) -> i128 { unimplemented!() }

  /// Wrapping (modular) negation. Computes -self, wrapping around at the boundary of the type.
  pub fn wrapping_neg(self) -> i128 { unimplemented!() }

  /// Wrapping (modular) exponentiation. Computes self.pow(exp), wrapping around at the boundary of the type.
  pub fn wrapping_pow(self, exp: u32) -> i128 { unimplemented!() }

  /// Wrapping (modular) remainder. Computes self % rhs, wrapping around at the boundary of the type.
  pub fn wrapping_rem(self, rhs: i128) -> i128 { unimplemented!() }

  /// Wrapping Euclidean remainder. Computes self.rem_euclid(rhs), wrapping around at the boundary of the type.
  pub fn wrapping_rem_euclid(self, rhs: i128) -> i128 { unimplemented!() }

  /// Panic-free bitwise shift-left; yields self << mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shl(self, rhs: u32) -> i128 { unimplemented!() }

  /// Panic-free bitwise shift-right; yields self >> mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shr(self, rhs: u32) -> i128 { unimplemented!() }

  /// Wrapping (modular) subtraction. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub(self, rhs: i128) -> i128 { unimplemented!() }

  /// Wrapping (modular) subtraction with an unsigned integer. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub_unsigned(self, rhs: u128) -> i128 { unimplemented!() }

}
