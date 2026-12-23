/// The 64-bit signed integer type.
impl i64 {

  /// Computes the absolute value of self.
  pub fn abs(self) -> i64 { unimplemented!() }

  /// Computes the absolute difference between self and other.
  pub fn abs_diff(self, other: i64) -> u64 { unimplemented!() }

  /// Use `i64::add(self, other: i64)` to obtain `i64`.
  pub fn add(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::add_assign(&mut self, other: i64)` to obtain `()`.
  pub fn add_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Use `i64::backward(start: i64, n: usize)` to obtain `i64`.
  pub fn backward(start: i64, n: usize) -> i64 { unimplemented!() }

  /// Use `i64::backward_checked(start: i64, n: usize)` to obtain `Option<i64>`.
  pub fn backward_checked(start: i64, n: usize) -> Option<i64> { unimplemented!() }

  /// Use `i64::backward_overflowing(start: i64, n: usize)` to obtain `(i64, bool)`.
  pub fn backward_overflowing(start: i64, n: usize) -> (i64, bool) { unimplemented!() }

  /// Use `i64::backward_unchecked(start: i64, n: usize)` to obtain `i64`.
  pub fn backward_unchecked(start: i64, n: usize) -> i64 { unimplemented!() }

  /// Use `i64::bitand(self, rhs: i64)` to obtain `i64`.
  pub fn bitand(self, rhs: i64) -> i64 { unimplemented!() }

  /// Use `i64::bitand_assign(&mut self, other: i64)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Use `i64::bitor(self, rhs: i64)` to obtain `i64`.
  pub fn bitor(self, rhs: i64) -> i64 { unimplemented!() }

  /// Use `i64::bitor_assign(&mut self, other: i64)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Use `i64::bitxor(self, other: i64)` to obtain `i64`.
  pub fn bitxor(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::bitxor_assign(&mut self, other: i64)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Use `i64::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `i64::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calculates self − rhs − borrow and checks for overflow.
  pub fn borrowing_sub(self, rhs: i64, borrow: bool) -> (i64, bool) { unimplemented!() }

  /// Calculates self + rhs + carry and checks for overflow.
  pub fn carrying_add(self, rhs: i64, carry: bool) -> (i64, bool) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry without the possibility to overflow.
  pub fn carrying_mul(self, rhs: i64, carry: i64) -> (u64, i64) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry + add without the possibility to overflow.
  pub fn carrying_mul_add( self, rhs: i64, carry: i64, add: i64, ) -> (u64, i64) { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as an unsigned integer of the same size.
  pub fn cast_unsigned(self) -> u64 { unimplemented!() }

  /// Checked absolute value. Computes self.abs(), returning None if self == MIN.
  pub fn checked_abs(self) -> Option<i64> { unimplemented!() }

  /// Checked integer addition. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked addition with an unsigned integer. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add_unsigned(self, rhs: u64) -> Option<i64> { unimplemented!() }

  /// Converts self to the target integer type, returning None if the value is not representable by the target type.
  pub fn checked_cast(self) -> Option<T>where T: CheckedCastFromInt<i64>, { unimplemented!() }

  /// Use `i64::checked_cast_from(value: i8)` to obtain `Option<i64>`.
  pub fn checked_cast_from(value: i8) -> Option<i64> { unimplemented!() }

  /// Checked conversion of self to an unsigned integer of the same size, returning None if self is negative.
  pub fn checked_cast_unsigned(self) -> Option<u64> { unimplemented!() }

  /// Checked integer division. Computes self / rhs, returning None if rhs == 0 or the division results in overflow.
  pub fn checked_div(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked Euclidean division. Computes self.div_euclid(rhs), returning None if rhs == 0 or the division results in overflow.
  pub fn checked_div_euclid(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked integer division without remainder. Computes self / rhs, returning None if rhs == 0, the division results in overflow, or self % rhs != 0.
  pub fn checked_div_exact(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn checked_ilog(self, base: i64) -> Option<u32> { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn checked_ilog10(self) -> Option<u32> { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn checked_ilog2(self) -> Option<u32> { unimplemented!() }

  /// Returns the integer square root of the number, rounded down.
  pub fn checked_isqrt(self) -> Option<i64> { unimplemented!() }

  /// Checked integer multiplication. Computes self * rhs, returning None if overflow occurred.
  pub fn checked_mul(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked negation. Computes -self, returning None if self == MIN.
  pub fn checked_neg(self) -> Option<i64> { unimplemented!() }

  /// If rhs is positive, calculates the smallest value greater than or equal to self that is a multiple of rhs. If rhs is negative, calculates the largest value less than or equal to self that is a multiple of rhs. Returns None if rhs is zero or the operation would result in overflow.
  pub fn checked_next_multiple_of(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked exponentiation. Computes self.pow(exp), returning None if overflow occurred.
  pub fn checked_pow(self, exp: u32) -> Option<i64> { unimplemented!() }

  /// Checked integer remainder. Computes self % rhs, returning None if rhs == 0 or the division results in overflow.
  pub fn checked_rem(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked Euclidean remainder. Computes self.rem_euclid(rhs), returning None if rhs == 0 or the division results in overflow.
  pub fn checked_rem_euclid(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked shift left. Computes self << rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shl(self, rhs: u32) -> Option<i64> { unimplemented!() }

  /// Checked shift right. Computes self >> rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shr(self, rhs: u32) -> Option<i64> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Checked subtraction with an unsigned integer. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub_unsigned(self, rhs: u64) -> Option<i64> { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, returning None if the value is outside the bounds of the smaller type.
  pub fn checked_truncate(self) -> Option<Target>where i64: TruncateTarget<Target>, { unimplemented!() }

  /// Use `i64::clamp(self, min: i64, max: i64)` to obtain `i64`.
  pub fn clamp(self, min: i64, max: i64) -> i64 { unimplemented!() }

  /// Clamps this number to a symmetric range centred around zero.
  pub fn clamp_magnitude(self, limit: u64) -> i64 { unimplemented!() }

  /// Use `i64::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `i64::clone(&self)` to obtain `i64`.
  pub fn clone(&self) -> i64 { unimplemented!() }

  /// Use `i64::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `i64::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `i64::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `i64::cmp(&self, other: &i64)` to obtain `Ordering`.
  pub fn cmp(&self, other: &i64) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Returns the default value of 0
  pub fn default() -> i64 { unimplemented!() }

  /// Use `i64::disjoint_bitor(self, other: i64)` to obtain `i64`.
  pub fn disjoint_bitor(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::div(self, other: i64)` to obtain `i64`.
  pub fn div(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::div_assign(&mut self, other: i64)` to obtain `()`.
  pub fn div_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards positive infinity.
  pub fn div_ceil(self, rhs: i64) -> i64 { unimplemented!() }

  /// Calculates the quotient of Euclidean division of self by rhs.
  pub fn div_euclid(self, rhs: i64) -> i64 { unimplemented!() }

  /// Integer division without remainder. Computes self / rhs, returning None if self % rhs != 0.
  pub fn div_exact(self, rhs: i64) -> Option<i64> { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards negative infinity.
  pub fn div_floor(self, rhs: i64) -> i64 { unimplemented!() }

  /// Use `i64::eq(&self, other: &i64)` to obtain `bool`.
  pub fn eq(&self, other: &i64) -> bool { unimplemented!() }

  /// Format signed integers in the two’s-complement form.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Formats this integer as a signed decimal number, using the memory pointed to by buf as storage for the returned string slice.
  pub fn format_into(self, buf: &mut NumBuffer<i64>) -> &str { unimplemented!() }

  /// Use `i64::forward(start: i64, n: usize)` to obtain `i64`.
  pub fn forward(start: i64, n: usize) -> i64 { unimplemented!() }

  /// Use `i64::forward_checked(start: i64, n: usize)` to obtain `Option<i64>`.
  pub fn forward_checked(start: i64, n: usize) -> Option<i64> { unimplemented!() }

  /// Use `i64::forward_overflowing(start: i64, n: usize)` to obtain `(i64, bool)`.
  pub fn forward_overflowing(start: i64, n: usize) -> (i64, bool) { unimplemented!() }

  /// Use `i64::forward_unchecked(start: i64, n: usize)` to obtain `i64`.
  pub fn forward_unchecked(start: i64, n: usize) -> i64 { unimplemented!() }

  /// Use `i64::from(val: I64<E>)` to obtain `i64`.
  pub fn from(val: I64<E>) -> i64 { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with decimal digits.
  pub fn from_ascii_bytes(src: T) -> Result<i64, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with digits in a given base.
  pub fn from_ascii_bytes_radix( src: T, radix: u32, ) -> Result<i64, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: i64) -> i64 { unimplemented!() }

  /// Creates an integer value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: [u8; 8]) -> i64 { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: i64) -> i64 { unimplemented!() }

  /// Creates an integer value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: [u8; 8]) -> i64 { unimplemented!() }

  /// Creates an integer value from its memory representation as a byte array in native endianness.
  pub fn from_ne_bytes(bytes: [u8; 8]) -> i64 { unimplemented!() }

  /// Parses an integer from a string slice with decimal digits.
  pub fn from_str(src: &str) -> Result<i64, ParseIntError> { unimplemented!() }

  /// Parses an integer from a string slice with digits in a given base.
  pub fn from_str_radix(src: &str, radix: u32) -> Result<i64, ParseIntError> { unimplemented!() }

  /// Use `i64::ge(&self, other: &i64)` to obtain `bool`.
  pub fn ge(&self, other: &i64) -> bool { unimplemented!() }

  /// Use `i64::gt(&self, other: &i64)` to obtain `bool`.
  pub fn gt(&self, other: &i64) -> bool { unimplemented!() }

  /// Use `i64::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `i64::hash_slice(data: &[i64], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[i64], state: &mut H) -> () { unimplemented!() }

  /// Returns the index of the highest bit set to one in self, or None if self is 0.
  pub fn highest_one(self) -> Option<u32> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn ilog(self, base: i64) -> u32 { unimplemented!() }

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
  pub fn isolate_highest_one(self) -> i64 { unimplemented!() }

  /// Returns self with only the least significant bit set, or 0 if the input is 0.
  pub fn isolate_lowest_one(self) -> i64 { unimplemented!() }

  /// Returns the integer square root of the number, rounded down.
  pub fn isqrt(self) -> i64 { unimplemented!() }

  /// Use `i64::le(&self, other: &i64)` to obtain `bool`.
  pub fn le(&self, other: &i64) -> bool { unimplemented!() }

  /// Returns the number of leading ones in the binary representation of self.
  pub fn leading_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Returns the index of the lowest bit set to one in self, or None if self is 0.
  pub fn lowest_one(self) -> Option<u32> { unimplemented!() }

  /// Use `i64::lt(&self, other: &i64)` to obtain `bool`.
  pub fn lt(&self, other: &i64) -> bool { unimplemented!() }

  /// Use `i64::max(self, other: i64)` to obtain `i64`.
  pub fn max(self, other: i64) -> i64 { unimplemented!() }

  /// New code should prefer to use i64::MAX instead.
  pub fn max_value() -> i64 { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, rhs: i64) -> i64 { unimplemented!() }

  /// Use `i64::min(self, other: i64)` to obtain `i64`.
  pub fn min(self, other: i64) -> i64 { unimplemented!() }

  /// New code should prefer to use i64::MIN instead.
  pub fn min_value() -> i64 { unimplemented!() }

  /// Use `i64::mul(self, other: i64)` to obtain `i64`.
  pub fn mul(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::mul_assign(&mut self, other: i64)` to obtain `()`.
  pub fn mul_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Use `i64::ne(&self, other: &i64)` to obtain `bool`.
  pub fn ne(&self, other: &i64) -> bool { unimplemented!() }

  /// Use `i64::neg(self)` to obtain `i64`.
  pub fn neg(self) -> i64 { unimplemented!() }

  /// If rhs is positive, calculates the smallest value greater than or equal to self that is a multiple of rhs. If rhs is negative, calculates the largest value less than or equal to self that is a multiple of rhs.
  pub fn next_multiple_of(self, rhs: i64) -> i64 { unimplemented!() }

  /// Use `i64::not(self)` to obtain `i64`.
  pub fn not(self) -> i64 { unimplemented!() }

  /// Computes the absolute value of self.
  pub fn overflowing_abs(self) -> (i64, bool) { unimplemented!() }

  /// Calculates self + rhs.
  pub fn overflowing_add(self, rhs: i64) -> (i64, bool) { unimplemented!() }

  /// Calculates self + rhs with an unsigned rhs.
  pub fn overflowing_add_unsigned(self, rhs: u64) -> (i64, bool) { unimplemented!() }

  /// Calculates the divisor when self is divided by rhs.
  pub fn overflowing_div(self, rhs: i64) -> (i64, bool) { unimplemented!() }

  /// Calculates the quotient of Euclidean division self.div_euclid(rhs).
  pub fn overflowing_div_euclid(self, rhs: i64) -> (i64, bool) { unimplemented!() }

  /// Calculates the multiplication of self and rhs.
  pub fn overflowing_mul(self, rhs: i64) -> (i64, bool) { unimplemented!() }

  /// Negates self, overflowing if this is equal to the minimum value.
  pub fn overflowing_neg(self) -> (i64, bool) { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn overflowing_pow(self, exp: u32) -> (i64, bool) { unimplemented!() }

  /// Calculates the remainder when self is divided by rhs.
  pub fn overflowing_rem(self, rhs: i64) -> (i64, bool) { unimplemented!() }

  /// Overflowing Euclidean remainder. Calculates self.rem_euclid(rhs).
  pub fn overflowing_rem_euclid(self, rhs: i64) -> (i64, bool) { unimplemented!() }

  /// Shifts self left by rhs bits.
  pub fn overflowing_shl(self, rhs: u32) -> (i64, bool) { unimplemented!() }

  /// Shifts self right by rhs bits.
  pub fn overflowing_shr(self, rhs: u32) -> (i64, bool) { unimplemented!() }

  /// Calculates self - rhs.
  pub fn overflowing_sub(self, rhs: i64) -> (i64, bool) { unimplemented!() }

  /// Calculates self - rhs with an unsigned rhs.
  pub fn overflowing_sub_unsigned(self, rhs: u64) -> (i64, bool) { unimplemented!() }

  /// Use `i64::partial_cmp(&self, other: &i64)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &i64) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> i64 { unimplemented!() }

  /// Use `i64::product(iter: I)` to obtain `i64where I: Iterator<Item = i64>,`.
  pub fn product(iter: I) -> i64where I: Iterator<Item = i64>, { unimplemented!() }

  /// Use `i64::rem(self, other: i64)` to obtain `i64`.
  pub fn rem(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::rem_assign(&mut self, other: i64)` to obtain `()`.
  pub fn rem_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Calculates the least nonnegative remainder of self when divided by rhs.
  pub fn rem_euclid(self, rhs: i64) -> i64 { unimplemented!() }

  /// Reverses the order of bits in the integer. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> i64 { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> i64 { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> i64 { unimplemented!() }

  /// Use `i64::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `i64`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> i64 { unimplemented!() }

  /// Saturating absolute value. Computes self.abs(), returning MAX if self == MIN instead of overflowing.
  pub fn saturating_abs(self) -> i64 { unimplemented!() }

  /// Saturating integer addition. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add(self, rhs: i64) -> i64 { unimplemented!() }

  /// Saturating addition with an unsigned integer. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add_unsigned(self, rhs: u64) -> i64 { unimplemented!() }

  /// Converts self to the target integer type, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_cast(self) -> Twhere T: BoundedCastFromInt<i64>, { unimplemented!() }

  /// Use `i64::saturating_cast_from(value: i8)` to obtain `i64`.
  pub fn saturating_cast_from(value: i8) -> i64 { unimplemented!() }

  /// Saturating conversion of self to an unsigned integer of the same size.
  pub fn saturating_cast_unsigned(self) -> u64 { unimplemented!() }

  /// Saturating integer division. Computes self / rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_div(self, rhs: i64) -> i64 { unimplemented!() }

  /// Saturating integer multiplication. Computes self * rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_mul(self, rhs: i64) -> i64 { unimplemented!() }

  /// Saturating integer negation. Computes -self, returning MAX if self == MIN instead of overflowing.
  pub fn saturating_neg(self) -> i64 { unimplemented!() }

  /// Saturating integer exponentiation. Computes self.pow(exp), saturating at the numeric bounds instead of overflowing.
  pub fn saturating_pow(self, exp: u32) -> i64 { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub(self, rhs: i64) -> i64 { unimplemented!() }

  /// Saturating subtraction with an unsigned integer. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub_unsigned(self, rhs: u64) -> i64 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, saturating at numeric bounds instead of truncating.
  pub fn saturating_truncate(self) -> Targetwhere i64: TruncateTarget<Target>, { unimplemented!() }

  /// Use `i64::shl(self, other: i64)` to obtain `i64`.
  pub fn shl(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::shl_assign(&mut self, other: i64)` to obtain `()`.
  pub fn shl_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Exact shift left. Computes self << rhs as long as it can be reversed losslessly.
  pub fn shl_exact(self, rhs: u32) -> Option<i64> { unimplemented!() }

  /// Use `i64::shr(self, other: i64)` to obtain `i64`.
  pub fn shr(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::shr_assign(&mut self, other: i64)` to obtain `()`.
  pub fn shr_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Exact shift right. Computes self >> rhs as long as it can be reversed losslessly.
  pub fn shr_exact(self, rhs: u32) -> Option<i64> { unimplemented!() }

  /// Returns a number representing sign of self.
  pub fn signum(self) -> i64 { unimplemented!() }

  /// Use `i64::steps_between(start: &i64, end: &i64)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(start: &i64, end: &i64) -> (usize, Option<usize>) { unimplemented!() }

  /// Strict absolute value. Computes self.abs(), panicking if self == MIN.
  pub fn strict_abs(self) -> i64 { unimplemented!() }

  /// Strict integer addition. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add(self, rhs: i64) -> i64 { unimplemented!() }

  /// Strict addition with an unsigned integer. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add_unsigned(self, rhs: u64) -> i64 { unimplemented!() }

  /// Converts self to the target integer type, panicking if the value is not representable by the target type.
  pub fn strict_cast(self) -> Twhere T: CheckedCastFromInt<i64>, { unimplemented!() }

  /// Use `i64::strict_cast_from(value: i8)` to obtain `i64`.
  pub fn strict_cast_from(value: i8) -> i64 { unimplemented!() }

  /// Strict conversion of self to an unsigned integer of the same size, which panics if self is negative.
  pub fn strict_cast_unsigned(self) -> u64 { unimplemented!() }

  /// Strict integer division. Computes self / rhs, panicking if overflow occurred.
  pub fn strict_div(self, rhs: i64) -> i64 { unimplemented!() }

  /// Strict Euclidean division. Computes self.div_euclid(rhs), panicking if overflow occurred.
  pub fn strict_div_euclid(self, rhs: i64) -> i64 { unimplemented!() }

  /// Strict integer multiplication. Computes self * rhs, panicking if overflow occurred.
  pub fn strict_mul(self, rhs: i64) -> i64 { unimplemented!() }

  /// Strict negation. Computes -self, panicking if self == MIN.
  pub fn strict_neg(self) -> i64 { unimplemented!() }

  /// Strict exponentiation. Computes self.pow(exp), panicking if overflow occurred.
  pub fn strict_pow(self, exp: u32) -> i64 { unimplemented!() }

  /// Strict integer remainder. Computes self % rhs, panicking if the division results in overflow.
  pub fn strict_rem(self, rhs: i64) -> i64 { unimplemented!() }

  /// Strict Euclidean remainder. Computes self.rem_euclid(rhs), panicking if the division results in overflow.
  pub fn strict_rem_euclid(self, rhs: i64) -> i64 { unimplemented!() }

  /// Strict shift left. Computes self << rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shl(self, rhs: u32) -> i64 { unimplemented!() }

  /// Strict shift right. Computes self >> rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shr(self, rhs: u32) -> i64 { unimplemented!() }

  /// Strict integer subtraction. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub(self, rhs: i64) -> i64 { unimplemented!() }

  /// Strict subtraction with an unsigned integer. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub_unsigned(self, rhs: u64) -> i64 { unimplemented!() }

  /// Use `i64::sub(self, other: i64)` to obtain `i64`.
  pub fn sub(self, other: i64) -> i64 { unimplemented!() }

  /// Use `i64::sub_assign(&mut self, other: i64)` to obtain `()`.
  pub fn sub_assign(&mut self, other: i64) -> () { unimplemented!() }

  /// Use `i64::sum(iter: I)` to obtain `i64where I: Iterator<Item = i64>,`.
  pub fn sum(iter: I) -> i64where I: Iterator<Item = i64>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> i64 { unimplemented!() }

  /// Swaps bytes of self on little endian targets.
  pub fn to_be(self) -> i64 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> [u8 { unimplemented!() }

  /// Swaps bytes of self on big endian targets.
  pub fn to_le(self) -> i64 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> [u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> [u8 { unimplemented!() }

  /// Use `i64::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `i64::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing ones in the binary representation of self.
  pub fn trailing_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, preserving the least significant bits.
  pub fn truncate(self) -> Targetwhere i64: TruncateTarget<Target>, { unimplemented!() }

  /// Tries to create a bool from an integer type. Returns an error if the integer is not 0 or 1.
  pub fn try_from(i: i64) -> Result<bool, <bool as TryFrom<i64>>::Error> { unimplemented!() }

  /// Use `i64::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `i64::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Unbounded shift left. Computes self << rhs, without bounding the value of rhs.
  pub fn unbounded_shl(self, rhs: u32) -> i64 { unimplemented!() }

  /// Unbounded shift right. Computes self >> rhs, without bounding the value of rhs.
  pub fn unbounded_shr(self, rhs: u32) -> i64 { unimplemented!() }

  /// Unchecked integer addition. Computes self + rhs, assuming overflow cannot occur.
  pub fn unchecked_add(self, rhs: i64) -> i64 { unimplemented!() }

  /// Converts self to the target integer type, assuming the value is representable by the target type.
  pub fn unchecked_cast(self) -> Twhere T: CheckedCastFromInt<i64>, { unimplemented!() }

  /// Use `i64::unchecked_cast_from(value: i8)` to obtain `i64`.
  pub fn unchecked_cast_from(value: i8) -> i64 { unimplemented!() }

  /// Unchecked integer division without remainder. Computes self / rhs.
  pub fn unchecked_div_exact(self, rhs: i64) -> i64 { unimplemented!() }

  /// Unchecked integer multiplication. Computes self * rhs, assuming overflow cannot occur.
  pub fn unchecked_mul(self, rhs: i64) -> i64 { unimplemented!() }

  /// Unchecked negation. Computes -self, assuming overflow cannot occur.
  pub fn unchecked_neg(self) -> i64 { unimplemented!() }

  /// Unchecked shift left. Computes self << rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shl(self, rhs: u32) -> i64 { unimplemented!() }

  /// Unchecked exact shift left. Computes self << rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than i64::BITS.
  pub fn unchecked_shl_exact(self, rhs: u32) -> i64 { unimplemented!() }

  /// Unchecked shift right. Computes self >> rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shr(self, rhs: u32) -> i64 { unimplemented!() }

  /// Unchecked exact shift right. Computes self >> rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than i64::BITS.
  pub fn unchecked_shr_exact(self, rhs: u32) -> i64 { unimplemented!() }

  /// Unchecked integer subtraction. Computes self - rhs, assuming overflow cannot occur.
  pub fn unchecked_sub(self, rhs: i64) -> i64 { unimplemented!() }

  /// Computes the absolute value of self without any wrapping or panicking.
  pub fn unsigned_abs(self) -> u64 { unimplemented!() }

  /// Widen to an integer of the same size or larger, preserving its value.
  pub fn widen(self) -> Targetwhere i64: WidenTarget<Target>, { unimplemented!() }

  /// Widening multiplication. Computes self * rhs, widening to a larger integer.
  pub fn widening_mul(self, rhs: i64) -> i128 { unimplemented!() }

  /// Wrapping (modular) absolute value. Computes self.abs(), wrapping around at the boundary of the type.
  pub fn wrapping_abs(self) -> i64 { unimplemented!() }

  /// Wrapping (modular) addition. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add(self, rhs: i64) -> i64 { unimplemented!() }

  /// Wrapping (modular) addition with an unsigned integer. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add_unsigned(self, rhs: u64) -> i64 { unimplemented!() }

  /// Converts self to the target integer type, wrapping around at the boundary of the target type.
  pub fn wrapping_cast(self) -> Twhere T: BoundedCastFromInt<i64>, { unimplemented!() }

  /// Use `i64::wrapping_cast_from(value: i8)` to obtain `i64`.
  pub fn wrapping_cast_from(value: i8) -> i64 { unimplemented!() }

  /// Wrapping (modular) division. Computes self / rhs, wrapping around at the boundary of the type.
  pub fn wrapping_div(self, rhs: i64) -> i64 { unimplemented!() }

  /// Wrapping Euclidean division. Computes self.div_euclid(rhs), wrapping around at the boundary of the type.
  pub fn wrapping_div_euclid(self, rhs: i64) -> i64 { unimplemented!() }

  /// Wrapping (modular) multiplication. Computes self * rhs, wrapping around at the boundary of the type.
  pub fn wrapping_mul(self, rhs: i64) -> i64 { unimplemented!() }

  /// Wrapping (modular) negation. Computes -self, wrapping around at the boundary of the type.
  pub fn wrapping_neg(self) -> i64 { unimplemented!() }

  /// Wrapping (modular) exponentiation. Computes self.pow(exp), wrapping around at the boundary of the type.
  pub fn wrapping_pow(self, exp: u32) -> i64 { unimplemented!() }

  /// Wrapping (modular) remainder. Computes self % rhs, wrapping around at the boundary of the type.
  pub fn wrapping_rem(self, rhs: i64) -> i64 { unimplemented!() }

  /// Wrapping Euclidean remainder. Computes self.rem_euclid(rhs), wrapping around at the boundary of the type.
  pub fn wrapping_rem_euclid(self, rhs: i64) -> i64 { unimplemented!() }

  /// Panic-free bitwise shift-left; yields self << mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shl(self, rhs: u32) -> i64 { unimplemented!() }

  /// Panic-free bitwise shift-right; yields self >> mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shr(self, rhs: u32) -> i64 { unimplemented!() }

  /// Wrapping (modular) subtraction. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub(self, rhs: i64) -> i64 { unimplemented!() }

  /// Wrapping (modular) subtraction with an unsigned integer. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub_unsigned(self, rhs: u64) -> i64 { unimplemented!() }

}
