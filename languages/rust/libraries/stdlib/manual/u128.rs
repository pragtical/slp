/// The 128-bit unsigned integer type.
impl u128 {

  /// Computes the absolute difference between self and other.
  pub fn abs_diff(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::add(self, other: u128)` to obtain `u128`.
  pub fn add(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::add_assign(&mut self, other: u128)` to obtain `()`.
  pub fn add_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Use `u128::backward(start: u128, n: usize)` to obtain `u128`.
  pub fn backward(start: u128, n: usize) -> u128 { unimplemented!() }

  /// Use `u128::backward_checked(start: u128, n: usize)` to obtain `Option<u128>`.
  pub fn backward_checked(start: u128, n: usize) -> Option<u128> { unimplemented!() }

  /// Use `u128::backward_overflowing(start: u128, n: usize)` to obtain `(u128, bool)`.
  pub fn backward_overflowing(start: u128, n: usize) -> (u128, bool) { unimplemented!() }

  /// Use `u128::backward_unchecked(start: u128, n: usize)` to obtain `u128`.
  pub fn backward_unchecked(start: u128, n: usize) -> u128 { unimplemented!() }

  /// Returns the minimum number of bits required to represent self.
  pub fn bit_width(self) -> u32 { unimplemented!() }

  /// Use `u128::bitand(self, rhs: u128)` to obtain `u128`.
  pub fn bitand(self, rhs: u128) -> u128 { unimplemented!() }

  /// Use `u128::bitand_assign(&mut self, other: u128)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Use `u128::bitor(self, rhs: u128)` to obtain `u128`.
  pub fn bitor(self, rhs: u128) -> u128 { unimplemented!() }

  /// Use `u128::bitor_assign(&mut self, other: u128)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Use `u128::bitxor(self, other: u128)` to obtain `u128`.
  pub fn bitxor(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::bitxor_assign(&mut self, other: u128)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Use `u128::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `u128::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calculates self − rhs − borrow and returns a tuple containing the difference and the output borrow.
  pub fn borrowing_sub(self, rhs: u128, borrow: bool) -> (u128, bool) { unimplemented!() }

  /// Calculates self + rhs + carry and returns a tuple containing the sum and the output carry (in that order).
  pub fn carrying_add(self, rhs: u128, carry: bool) -> (u128, bool) { unimplemented!() }

  /// Calculates the “full carryless multiplication” without the possibility to overflow.
  pub fn carrying_carryless_mul( self, rhs: u128, carry: u128, ) -> (u128, u128) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry without the possibility to overflow.
  pub fn carrying_mul(self, rhs: u128, carry: u128) -> (u128, u128) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry + add.
  pub fn carrying_mul_add(self, rhs: u128, carry: u128, add: u128) -> (u128, u128) { unimplemented!() }

  /// Performs a carry-less multiplication, returning the lower bits.
  pub fn carryless_mul(self, rhs: u128) -> u128 { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as a signed integer of the same size.
  pub fn cast_signed(self) -> i128 { unimplemented!() }

  /// Checked integer addition. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Checked addition with a signed integer. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add_signed(self, rhs: i128) -> Option<u128> { unimplemented!() }

  /// Converts self to the target integer type, returning None if the value is not representable by the target type.
  pub fn checked_cast(self) -> Option<T>where T: CheckedCastFromInt<u128>, { unimplemented!() }

  /// Use `u128::checked_cast_from(value: i8)` to obtain `Option<u128>`.
  pub fn checked_cast_from(value: i8) -> Option<u128> { unimplemented!() }

  /// Checked conversion of self to a signed integer of the same size, returning None if self is larger than the signed integer’s maximum value.
  pub fn checked_cast_signed(self) -> Option<i128> { unimplemented!() }

  /// Checked integer division. Computes self / rhs, returning None if rhs == 0.
  pub fn checked_div(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Checked Euclidean division. Computes self.div_euclid(rhs), returning None if rhs == 0.
  pub fn checked_div_euclid(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Checked integer division without remainder. Computes self / rhs, returning None if rhs == 0 or if self % rhs != 0.
  pub fn checked_div_exact(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn checked_ilog(self, base: u128) -> Option<u32> { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn checked_ilog10(self) -> Option<u32> { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn checked_ilog2(self) -> Option<u32> { unimplemented!() }

  /// Checked integer multiplication. Computes self * rhs, returning None if overflow occurred.
  pub fn checked_mul(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Checked negation. Computes -self, returning None unless self == 0.
  pub fn checked_neg(self) -> Option<u128> { unimplemented!() }

  /// Calculates the smallest value greater than or equal to self that is a multiple of rhs. Returns None if rhs is zero or the operation would result in overflow.
  pub fn checked_next_multiple_of(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self. If the next power of two is greater than the type’s maximum value, None is returned, otherwise the power of two is wrapped in Some.
  pub fn checked_next_power_of_two(self) -> Option<u128> { unimplemented!() }

  /// Checked exponentiation. Computes self.pow(exp), returning None if overflow occurred.
  pub fn checked_pow(self, exp: u32) -> Option<u128> { unimplemented!() }

  /// Checked integer remainder. Computes self % rhs, returning None if rhs == 0.
  pub fn checked_rem(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Checked Euclidean modulo. Computes self.rem_euclid(rhs), returning None if rhs == 0.
  pub fn checked_rem_euclid(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Checked shift left. Computes self << rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shl(self, rhs: u32) -> Option<u128> { unimplemented!() }

  /// Checked shift right. Computes self >> rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shr(self, rhs: u32) -> Option<u128> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs and checks if the result fits into an i128, returning None if overflow occurred.
  pub fn checked_signed_diff(self, rhs: u128) -> Option<i128> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Checked subtraction with a signed integer. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub_signed(self, rhs: i128) -> Option<u128> { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, returning None if the value is outside the bounds of the smaller type.
  pub fn checked_truncate(self) -> Option<Target>where u128: TruncateTarget<Target>, { unimplemented!() }

  /// Use `u128::clamp(self, min: u128, max: u128)` to obtain `u128`.
  pub fn clamp(self, min: u128, max: u128) -> u128 { unimplemented!() }

  /// Use `u128::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `u128::clone(&self)` to obtain `u128`.
  pub fn clone(&self) -> u128 { unimplemented!() }

  /// Use `u128::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `u128::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `u128::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `u128::cmp(&self, other: &u128)` to obtain `Ordering`.
  pub fn cmp(&self, other: &u128) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Returns the default value of 0
  pub fn default() -> u128 { unimplemented!() }

  /// Returns an integer with the least significant bits of self distributed to the bit locations specified by mask.
  pub fn deposit_bits(self, mask: u128) -> u128 { unimplemented!() }

  /// Use `u128::disjoint_bitor(self, other: u128)` to obtain `u128`.
  pub fn disjoint_bitor(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::div(self, other: u128)` to obtain `u128`.
  pub fn div(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::div_assign(&mut self, other: u128)` to obtain `()`.
  pub fn div_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards positive infinity.
  pub fn div_ceil(self, rhs: u128) -> u128 { unimplemented!() }

  /// Performs Euclidean division.
  pub fn div_euclid(self, rhs: u128) -> u128 { unimplemented!() }

  /// Integer division without remainder. Computes self / rhs, returning None if self % rhs != 0.
  pub fn div_exact(self, rhs: u128) -> Option<u128> { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards negative infinity.
  pub fn div_floor(self, rhs: u128) -> u128 { unimplemented!() }

  /// Use `u128::eq(&self, other: &u128)` to obtain `bool`.
  pub fn eq(&self, other: &u128) -> bool { unimplemented!() }

  /// Returns an integer with the bit locations specified by mask packed contiguously into the least significant bits of the result.
  pub fn extract_bits(self, mask: u128) -> u128 { unimplemented!() }

  /// Format unsigned integers in the radix.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Formats this integer as an unsigned decimal number, using the memory pointed to by buf as storage for the returned string slice.
  pub fn format_into(self, buf: &mut NumBuffer<u128>) -> &str { unimplemented!() }

  /// Use `u128::forward(start: u128, n: usize)` to obtain `u128`.
  pub fn forward(start: u128, n: usize) -> u128 { unimplemented!() }

  /// Use `u128::forward_checked(start: u128, n: usize)` to obtain `Option<u128>`.
  pub fn forward_checked(start: u128, n: usize) -> Option<u128> { unimplemented!() }

  /// Use `u128::forward_overflowing(start: u128, n: usize)` to obtain `(u128, bool)`.
  pub fn forward_overflowing(start: u128, n: usize) -> (u128, bool) { unimplemented!() }

  /// Use `u128::forward_unchecked(start: u128, n: usize)` to obtain `u128`.
  pub fn forward_unchecked(start: u128, n: usize) -> u128 { unimplemented!() }

  /// Use `u128::from(chr: AsciiChar)` to obtain `u128`.
  pub fn from(chr: AsciiChar) -> u128 { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with decimal digits.
  pub fn from_ascii_bytes(src: T) -> Result<u128, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with digits in a given base.
  pub fn from_ascii_bytes_radix( src: T, radix: u32, ) -> Result<u128, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: u128) -> u128 { unimplemented!() }

  /// Creates a native endian integer value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: [u8; 16]) -> u128 { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: u128) -> u128 { unimplemented!() }

  /// Creates a native endian integer value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: [u8; 16]) -> u128 { unimplemented!() }

  /// Creates a native endian integer value from its memory representation as a byte array in native endianness.
  pub fn from_ne_bytes(bytes: [u8; 16]) -> u128 { unimplemented!() }

  /// Parses an integer from a string slice with decimal digits.
  pub fn from_str(src: &str) -> Result<u128, ParseIntError> { unimplemented!() }

  /// Parses an integer from a string slice with digits in a given base.
  pub fn from_str_radix( src: &str, radix: u32, ) -> Result<u128, ParseIntError> { unimplemented!() }

  /// Performs a left funnel shift.
  pub fn funnel_shl(self, right: u128, n: u32) -> u128 { unimplemented!() }

  /// Performs a right funnel shift.
  pub fn funnel_shr(self, right: u128, n: u32) -> u128 { unimplemented!() }

  /// Use `u128::ge(&self, other: &u128)` to obtain `bool`.
  pub fn ge(&self, other: &u128) -> bool { unimplemented!() }

  /// Use `u128::gt(&self, other: &u128)` to obtain `bool`.
  pub fn gt(&self, other: &u128) -> bool { unimplemented!() }

  /// Use `u128::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `u128::hash_slice(data: &[u128], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[u128], state: &mut H) -> () { unimplemented!() }

  /// Returns the index of the highest bit set to one in self, or None if self is 0.
  pub fn highest_one(self) -> Option<u32> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn ilog(self, base: u128) -> u32 { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn ilog10(self) -> u32 { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn ilog2(self) -> u32 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if self is an integer multiple of rhs, and false otherwise.
  pub fn is_multiple_of(self, rhs: u128) -> bool { unimplemented!() }

  /// Returns true if and only if self == 2^k for some unsigned integer k.
  pub fn is_power_of_two(self) -> bool { unimplemented!() }

  /// Returns self with only the most significant bit set, or 0 if the input is 0.
  pub fn isolate_highest_one(self) -> u128 { unimplemented!() }

  /// Returns self with only the least significant bit set, or 0 if the input is 0.
  pub fn isolate_lowest_one(self) -> u128 { unimplemented!() }

  /// Returns the square root of the number, rounded down.
  pub fn isqrt(self) -> u128 { unimplemented!() }

  /// Use `u128::le(&self, other: &u128)` to obtain `bool`.
  pub fn le(&self, other: &u128) -> bool { unimplemented!() }

  /// Returns the number of leading ones in the binary representation of self.
  pub fn leading_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Returns the index of the lowest bit set to one in self, or None if self is 0.
  pub fn lowest_one(self) -> Option<u32> { unimplemented!() }

  /// Use `u128::lt(&self, other: &u128)` to obtain `bool`.
  pub fn lt(&self, other: &u128) -> bool { unimplemented!() }

  /// Use `u128::max(self, other: u128)` to obtain `u128`.
  pub fn max(self, other: u128) -> u128 { unimplemented!() }

  /// New code should prefer to use u128::MAX instead.
  pub fn max_value() -> u128 { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, rhs: u128) -> u128 { unimplemented!() }

  /// Use `u128::min(self, other: u128)` to obtain `u128`.
  pub fn min(self, other: u128) -> u128 { unimplemented!() }

  /// New code should prefer to use u128::MIN instead.
  pub fn min_value() -> u128 { unimplemented!() }

  /// Use `u128::mul(self, other: u128)` to obtain `u128`.
  pub fn mul(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::mul_assign(&mut self, other: u128)` to obtain `()`.
  pub fn mul_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Use `u128::ne(&self, other: &u128)` to obtain `bool`.
  pub fn ne(&self, other: &u128) -> bool { unimplemented!() }

  /// Calculates the smallest value greater than or equal to self that is a multiple of rhs.
  pub fn next_multiple_of(self, rhs: u128) -> u128 { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self.
  pub fn next_power_of_two(self) -> u128 { unimplemented!() }

  /// Use `u128::not(self)` to obtain `u128`.
  pub fn not(self) -> u128 { unimplemented!() }

  /// Calculates self + rhs.
  pub fn overflowing_add(self, rhs: u128) -> (u128, bool) { unimplemented!() }

  /// Calculates self + rhs with a signed rhs.
  pub fn overflowing_add_signed(self, rhs: i128) -> (u128, bool) { unimplemented!() }

  /// Calculates the divisor when self is divided by rhs.
  pub fn overflowing_div(self, rhs: u128) -> (u128, bool) { unimplemented!() }

  /// Calculates the quotient of Euclidean division self.div_euclid(rhs).
  pub fn overflowing_div_euclid(self, rhs: u128) -> (u128, bool) { unimplemented!() }

  /// Calculates the multiplication of self and rhs.
  pub fn overflowing_mul(self, rhs: u128) -> (u128, bool) { unimplemented!() }

  /// Negates self in an overflowing fashion.
  pub fn overflowing_neg(self) -> (u128, bool) { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn overflowing_pow(self, exp: u32) -> (u128, bool) { unimplemented!() }

  /// Calculates the remainder when self is divided by rhs.
  pub fn overflowing_rem(self, rhs: u128) -> (u128, bool) { unimplemented!() }

  /// Calculates the remainder self.rem_euclid(rhs) as if by Euclidean division.
  pub fn overflowing_rem_euclid(self, rhs: u128) -> (u128, bool) { unimplemented!() }

  /// Shifts self left by rhs bits.
  pub fn overflowing_shl(self, rhs: u32) -> (u128, bool) { unimplemented!() }

  /// Shifts self right by rhs bits.
  pub fn overflowing_shr(self, rhs: u32) -> (u128, bool) { unimplemented!() }

  /// Calculates self - rhs.
  pub fn overflowing_sub(self, rhs: u128) -> (u128, bool) { unimplemented!() }

  /// Calculates self - rhs with a signed rhs
  pub fn overflowing_sub_signed(self, rhs: i128) -> (u128, bool) { unimplemented!() }

  /// Use `u128::partial_cmp(&self, other: &u128)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &u128) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> u128 { unimplemented!() }

  /// Use `u128::product(iter: I)` to obtain `u128where I: Iterator<Item = u128>,`.
  pub fn product(iter: I) -> u128where I: Iterator<Item = u128>, { unimplemented!() }

  /// Use `u128::rem(self, other: u128)` to obtain `u128`.
  pub fn rem(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::rem_assign(&mut self, other: u128)` to obtain `()`.
  pub fn rem_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Calculates the least remainder of self when divided by rhs.
  pub fn rem_euclid(self, rhs: u128) -> u128 { unimplemented!() }

  /// Reverses the order of bits in the integer. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> u128 { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> u128 { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> u128 { unimplemented!() }

  /// Use `u128::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `u128`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> u128 { unimplemented!() }

  /// Saturating integer addition. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add(self, rhs: u128) -> u128 { unimplemented!() }

  /// Saturating addition with a signed integer. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add_signed(self, rhs: i128) -> u128 { unimplemented!() }

  /// Converts self to the target integer type, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_cast(self) -> Twhere T: BoundedCastFromInt<u128>, { unimplemented!() }

  /// Use `u128::saturating_cast_from(value: i8)` to obtain `u128`.
  pub fn saturating_cast_from(value: i8) -> u128 { unimplemented!() }

  /// Saturating conversion of self to a signed integer of the same size.
  pub fn saturating_cast_signed(self) -> i128 { unimplemented!() }

  /// Saturating integer division. Computes self / rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_div(self, rhs: u128) -> u128 { unimplemented!() }

  /// Saturating integer multiplication. Computes self * rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_mul(self, rhs: u128) -> u128 { unimplemented!() }

  /// Saturating integer exponentiation. Computes self.pow(exp), saturating at the numeric bounds instead of overflowing.
  pub fn saturating_pow(self, exp: u32) -> u128 { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub(self, rhs: u128) -> u128 { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub_signed(self, rhs: i128) -> u128 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, saturating at numeric bounds instead of truncating.
  pub fn saturating_truncate(self) -> Targetwhere u128: TruncateTarget<Target>, { unimplemented!() }

  /// Use `u128::shl(self, other: u128)` to obtain `u128`.
  pub fn shl(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::shl_assign(&mut self, other: u128)` to obtain `()`.
  pub fn shl_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Exact shift left. Computes self << rhs as long as it can be reversed losslessly.
  pub fn shl_exact(self, rhs: u32) -> Option<u128> { unimplemented!() }

  /// Use `u128::shr(self, other: u128)` to obtain `u128`.
  pub fn shr(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::shr_assign(&mut self, other: u128)` to obtain `()`.
  pub fn shr_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Exact shift right. Computes self >> rhs as long as it can be reversed losslessly.
  pub fn shr_exact(self, rhs: u32) -> Option<u128> { unimplemented!() }

  /// Use `u128::steps_between(start: &u128, end: &u128)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(start: &u128, end: &u128) -> (usize, Option<usize>) { unimplemented!() }

  /// Strict integer addition. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add(self, rhs: u128) -> u128 { unimplemented!() }

  /// Strict addition with a signed integer. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add_signed(self, rhs: i128) -> u128 { unimplemented!() }

  /// Converts self to the target integer type, panicking if the value is not representable by the target type.
  pub fn strict_cast(self) -> Twhere T: CheckedCastFromInt<u128>, { unimplemented!() }

  /// Use `u128::strict_cast_from(value: i8)` to obtain `u128`.
  pub fn strict_cast_from(value: i8) -> u128 { unimplemented!() }

  /// Strict conversion of self to a signed integer of the same size, which panics if self is larger than the signed integer’s maximum value.
  pub fn strict_cast_signed(self) -> i128 { unimplemented!() }

  /// Strict integer division. Computes self / rhs.
  pub fn strict_div(self, rhs: u128) -> u128 { unimplemented!() }

  /// Strict Euclidean division. Computes self.div_euclid(rhs).
  pub fn strict_div_euclid(self, rhs: u128) -> u128 { unimplemented!() }

  /// Strict integer multiplication. Computes self * rhs, panicking if overflow occurred.
  pub fn strict_mul(self, rhs: u128) -> u128 { unimplemented!() }

  /// Strict negation. Computes -self, panicking unless self == 0.
  pub fn strict_neg(self) -> u128 { unimplemented!() }

  /// Strict exponentiation. Computes self.pow(exp), panicking if overflow occurred.
  pub fn strict_pow(self, exp: u32) -> u128 { unimplemented!() }

  /// Strict integer remainder. Computes self % rhs.
  pub fn strict_rem(self, rhs: u128) -> u128 { unimplemented!() }

  /// Strict Euclidean modulo. Computes self.rem_euclid(rhs).
  pub fn strict_rem_euclid(self, rhs: u128) -> u128 { unimplemented!() }

  /// Strict shift left. Computes self << rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shl(self, rhs: u32) -> u128 { unimplemented!() }

  /// Strict shift right. Computes self >> rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shr(self, rhs: u32) -> u128 { unimplemented!() }

  /// Strict integer subtraction. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub(self, rhs: u128) -> u128 { unimplemented!() }

  /// Strict subtraction with a signed integer. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub_signed(self, rhs: i128) -> u128 { unimplemented!() }

  /// Use `u128::sub(self, other: u128)` to obtain `u128`.
  pub fn sub(self, other: u128) -> u128 { unimplemented!() }

  /// Use `u128::sub_assign(&mut self, other: u128)` to obtain `()`.
  pub fn sub_assign(&mut self, other: u128) -> () { unimplemented!() }

  /// Use `u128::sum(iter: I)` to obtain `u128where I: Iterator<Item = u128>,`.
  pub fn sum(iter: I) -> u128where I: Iterator<Item = u128>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> u128 { unimplemented!() }

  /// Converts self to big endian from the target’s endianness.
  pub fn to_be(self) -> u128 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> [u8 { unimplemented!() }

  /// Converts self to little endian from the target’s endianness.
  pub fn to_le(self) -> u128 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> [u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> [u8 { unimplemented!() }

  /// Use `u128::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `u128::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing ones in the binary representation of self.
  pub fn trailing_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, preserving the least significant bits.
  pub fn truncate(self) -> Targetwhere u128: TruncateTarget<Target>, { unimplemented!() }

  /// Tries to create the target number type from a source number type. This returns an error if the source value is less than u128::MIN.
  pub fn try_from(u: i8) -> Result<u128, <u128 as TryFrom<i8>>::Error> { unimplemented!() }

  /// Use `u128::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `u128::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Unbounded shift left. Computes self << rhs, without bounding the value of rhs.
  pub fn unbounded_shl(self, rhs: u32) -> u128 { unimplemented!() }

  /// Unbounded shift right. Computes self >> rhs, without bounding the value of rhs.
  pub fn unbounded_shr(self, rhs: u32) -> u128 { unimplemented!() }

  /// Unchecked integer addition. Computes self + rhs, assuming overflow cannot occur.
  pub fn unchecked_add(self, rhs: u128) -> u128 { unimplemented!() }

  /// Converts self to the target integer type, assuming the value is representable by the target type.
  pub fn unchecked_cast(self) -> Twhere T: CheckedCastFromInt<u128>, { unimplemented!() }

  /// Use `u128::unchecked_cast_from(value: i8)` to obtain `u128`.
  pub fn unchecked_cast_from(value: i8) -> u128 { unimplemented!() }

  /// Same value as self | other, but UB if any bit position is set in both inputs.
  pub fn unchecked_disjoint_bitor(self, other: u128) -> u128 { unimplemented!() }

  /// Unchecked integer division without remainder. Computes self / rhs.
  pub fn unchecked_div_exact(self, rhs: u128) -> u128 { unimplemented!() }

  /// Unchecked funnel shift left.
  pub fn unchecked_funnel_shl(self, right: u128, n: u32) -> u128 { unimplemented!() }

  /// Unchecked funnel shift right.
  pub fn unchecked_funnel_shr(self, right: u128, n: u32) -> u128 { unimplemented!() }

  /// Unchecked integer multiplication. Computes self * rhs, assuming overflow cannot occur.
  pub fn unchecked_mul(self, rhs: u128) -> u128 { unimplemented!() }

  /// Unchecked shift left. Computes self << rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shl(self, rhs: u32) -> u128 { unimplemented!() }

  /// Unchecked exact shift left. Computes self << rhs, assuming the operation can be losslessly reversed rhs cannot be larger than u128::BITS.
  pub fn unchecked_shl_exact(self, rhs: u32) -> u128 { unimplemented!() }

  /// Unchecked shift right. Computes self >> rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shr(self, rhs: u32) -> u128 { unimplemented!() }

  /// Unchecked exact shift right. Computes self >> rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than u128::BITS.
  pub fn unchecked_shr_exact(self, rhs: u32) -> u128 { unimplemented!() }

  /// Unchecked integer subtraction. Computes self - rhs, assuming overflow cannot occur.
  pub fn unchecked_sub(self, rhs: u128) -> u128 { unimplemented!() }

  /// Widen to an integer of the same size or larger, preserving its value.
  pub fn widen(self) -> Targetwhere u128: WidenTarget<Target>, { unimplemented!() }

  /// Wrapping (modular) addition. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add(self, rhs: u128) -> u128 { unimplemented!() }

  /// Wrapping (modular) addition with a signed integer. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add_signed(self, rhs: i128) -> u128 { unimplemented!() }

  /// Converts self to the target integer type, wrapping around at the boundary of the target type.
  pub fn wrapping_cast(self) -> Twhere T: BoundedCastFromInt<u128>, { unimplemented!() }

  /// Use `u128::wrapping_cast_from(value: i8)` to obtain `u128`.
  pub fn wrapping_cast_from(value: i8) -> u128 { unimplemented!() }

  /// Wrapping (modular) division. Computes self / rhs.
  pub fn wrapping_div(self, rhs: u128) -> u128 { unimplemented!() }

  /// Wrapping Euclidean division. Computes self.div_euclid(rhs).
  pub fn wrapping_div_euclid(self, rhs: u128) -> u128 { unimplemented!() }

  /// Wrapping (modular) multiplication. Computes self * rhs, wrapping around at the boundary of the type.
  pub fn wrapping_mul(self, rhs: u128) -> u128 { unimplemented!() }

  /// Wrapping (modular) negation. Computes -self, wrapping around at the boundary of the type.
  pub fn wrapping_neg(self) -> u128 { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to n. If the next power of two is greater than the type’s maximum value, the return value is wrapped to 0.
  pub fn wrapping_next_power_of_two(self) -> u128 { unimplemented!() }

  /// Wrapping (modular) exponentiation. Computes self.pow(exp), wrapping around at the boundary of the type.
  pub fn wrapping_pow(self, exp: u32) -> u128 { unimplemented!() }

  /// Wrapping (modular) remainder. Computes self % rhs.
  pub fn wrapping_rem(self, rhs: u128) -> u128 { unimplemented!() }

  /// Wrapping Euclidean modulo. Computes self.rem_euclid(rhs).
  pub fn wrapping_rem_euclid(self, rhs: u128) -> u128 { unimplemented!() }

  /// Panic-free bitwise shift-left; yields self << mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shl(self, rhs: u32) -> u128 { unimplemented!() }

  /// Panic-free bitwise shift-right; yields self >> mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shr(self, rhs: u32) -> u128 { unimplemented!() }

  /// Wrapping (modular) subtraction. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub(self, rhs: u128) -> u128 { unimplemented!() }

  /// Wrapping (modular) subtraction with a signed integer. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub_signed(self, rhs: i128) -> u128 { unimplemented!() }

}
