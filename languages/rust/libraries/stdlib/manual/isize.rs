/// The pointer-sized signed integer type.
impl isize {

  /// Computes the absolute value of self.
  pub fn abs(self) -> isize { unimplemented!() }

  /// Computes the absolute difference between self and other.
  pub fn abs_diff(self, other: isize) -> usize { unimplemented!() }

  /// Use `isize::add(self, other: isize)` to obtain `isize`.
  pub fn add(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::add_assign(&mut self, other: isize)` to obtain `()`.
  pub fn add_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Use `isize::backward(start: isize, n: usize)` to obtain `isize`.
  pub fn backward(start: isize, n: usize) -> isize { unimplemented!() }

  /// Use `isize::backward_checked(start: isize, n: usize)` to obtain `Option<isize>`.
  pub fn backward_checked(start: isize, n: usize) -> Option<isize> { unimplemented!() }

  /// Use `isize::backward_overflowing(start: isize, n: usize)` to obtain `(isize, bool)`.
  pub fn backward_overflowing(start: isize, n: usize) -> (isize, bool) { unimplemented!() }

  /// Use `isize::backward_unchecked(start: isize, n: usize)` to obtain `isize`.
  pub fn backward_unchecked(start: isize, n: usize) -> isize { unimplemented!() }

  /// Use `isize::bitand(self, rhs: isize)` to obtain `isize`.
  pub fn bitand(self, rhs: isize) -> isize { unimplemented!() }

  /// Use `isize::bitand_assign(&mut self, other: isize)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Use `isize::bitor(self, rhs: isize)` to obtain `isize`.
  pub fn bitor(self, rhs: isize) -> isize { unimplemented!() }

  /// Use `isize::bitor_assign(&mut self, other: isize)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Use `isize::bitxor(self, other: isize)` to obtain `isize`.
  pub fn bitxor(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::bitxor_assign(&mut self, other: isize)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Use `isize::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `isize::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calculates self − rhs − borrow and checks for overflow.
  pub fn borrowing_sub(self, rhs: isize, borrow: bool) -> (isize, bool) { unimplemented!() }

  /// Calculates self + rhs + carry and checks for overflow.
  pub fn carrying_add(self, rhs: isize, carry: bool) -> (isize, bool) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry without the possibility to overflow.
  pub fn carrying_mul(self, rhs: isize, carry: isize) -> (usize, isize) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry + add without the possibility to overflow.
  pub fn carrying_mul_add( self, rhs: isize, carry: isize, add: isize, ) -> (usize, isize) { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as an unsigned integer of the same size.
  pub fn cast_unsigned(self) -> usize { unimplemented!() }

  /// Checked absolute value. Computes self.abs(), returning None if self == MIN.
  pub fn checked_abs(self) -> Option<isize> { unimplemented!() }

  /// Checked integer addition. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked addition with an unsigned integer. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add_unsigned(self, rhs: usize) -> Option<isize> { unimplemented!() }

  /// Converts self to the target integer type, returning None if the value is not representable by the target type.
  pub fn checked_cast(self) -> Option<T>where T: CheckedCastFromInt<isize>, { unimplemented!() }

  /// Use `isize::checked_cast_from(value: i8)` to obtain `Option<isize>`.
  pub fn checked_cast_from(value: i8) -> Option<isize> { unimplemented!() }

  /// Checked conversion of self to an unsigned integer of the same size, returning None if self is negative.
  pub fn checked_cast_unsigned(self) -> Option<usize> { unimplemented!() }

  /// Checked integer division. Computes self / rhs, returning None if rhs == 0 or the division results in overflow.
  pub fn checked_div(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked Euclidean division. Computes self.div_euclid(rhs), returning None if rhs == 0 or the division results in overflow.
  pub fn checked_div_euclid(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked integer division without remainder. Computes self / rhs, returning None if rhs == 0, the division results in overflow, or self % rhs != 0.
  pub fn checked_div_exact(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn checked_ilog(self, base: isize) -> Option<u32> { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn checked_ilog10(self) -> Option<u32> { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn checked_ilog2(self) -> Option<u32> { unimplemented!() }

  /// Returns the integer square root of the number, rounded down.
  pub fn checked_isqrt(self) -> Option<isize> { unimplemented!() }

  /// Checked integer multiplication. Computes self * rhs, returning None if overflow occurred.
  pub fn checked_mul(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked negation. Computes -self, returning None if self == MIN.
  pub fn checked_neg(self) -> Option<isize> { unimplemented!() }

  /// If rhs is positive, calculates the smallest value greater than or equal to self that is a multiple of rhs. If rhs is negative, calculates the largest value less than or equal to self that is a multiple of rhs. Returns None if rhs is zero or the operation would result in overflow.
  pub fn checked_next_multiple_of(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked exponentiation. Computes self.pow(exp), returning None if overflow occurred.
  pub fn checked_pow(self, exp: u32) -> Option<isize> { unimplemented!() }

  /// Checked integer remainder. Computes self % rhs, returning None if rhs == 0 or the division results in overflow.
  pub fn checked_rem(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked Euclidean remainder. Computes self.rem_euclid(rhs), returning None if rhs == 0 or the division results in overflow.
  pub fn checked_rem_euclid(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked shift left. Computes self << rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shl(self, rhs: u32) -> Option<isize> { unimplemented!() }

  /// Checked shift right. Computes self >> rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shr(self, rhs: u32) -> Option<isize> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Checked subtraction with an unsigned integer. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub_unsigned(self, rhs: usize) -> Option<isize> { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, returning None if the value is outside the bounds of the smaller type.
  pub fn checked_truncate(self) -> Option<Target>where isize: TruncateTarget<Target>, { unimplemented!() }

  /// Use `isize::clamp(self, min: isize, max: isize)` to obtain `isize`.
  pub fn clamp(self, min: isize, max: isize) -> isize { unimplemented!() }

  /// Clamps this number to a symmetric range centred around zero.
  pub fn clamp_magnitude(self, limit: usize) -> isize { unimplemented!() }

  /// Use `isize::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `isize::clone(&self)` to obtain `isize`.
  pub fn clone(&self) -> isize { unimplemented!() }

  /// Use `isize::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `isize::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `isize::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `isize::cmp(&self, other: &isize)` to obtain `Ordering`.
  pub fn cmp(&self, other: &isize) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Returns the default value of 0
  pub fn default() -> isize { unimplemented!() }

  /// Use `isize::disjoint_bitor(self, other: isize)` to obtain `isize`.
  pub fn disjoint_bitor(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::div(self, other: isize)` to obtain `isize`.
  pub fn div(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::div_assign(&mut self, other: isize)` to obtain `()`.
  pub fn div_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards positive infinity.
  pub fn div_ceil(self, rhs: isize) -> isize { unimplemented!() }

  /// Calculates the quotient of Euclidean division of self by rhs.
  pub fn div_euclid(self, rhs: isize) -> isize { unimplemented!() }

  /// Integer division without remainder. Computes self / rhs, returning None if self % rhs != 0.
  pub fn div_exact(self, rhs: isize) -> Option<isize> { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards negative infinity.
  pub fn div_floor(self, rhs: isize) -> isize { unimplemented!() }

  /// Use `isize::eq(&self, other: &isize)` to obtain `bool`.
  pub fn eq(&self, other: &isize) -> bool { unimplemented!() }

  /// Format signed integers in the two’s-complement form.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Formats this integer as a signed decimal number, using the memory pointed to by buf as storage for the returned string slice.
  pub fn format_into(self, buf: &mut NumBuffer<isize>) -> &str { unimplemented!() }

  /// Use `isize::forward(start: isize, n: usize)` to obtain `isize`.
  pub fn forward(start: isize, n: usize) -> isize { unimplemented!() }

  /// Use `isize::forward_checked(start: isize, n: usize)` to obtain `Option<isize>`.
  pub fn forward_checked(start: isize, n: usize) -> Option<isize> { unimplemented!() }

  /// Use `isize::forward_overflowing(start: isize, n: usize)` to obtain `(isize, bool)`.
  pub fn forward_overflowing(start: isize, n: usize) -> (isize, bool) { unimplemented!() }

  /// Use `isize::forward_unchecked(start: isize, n: usize)` to obtain `isize`.
  pub fn forward_unchecked(start: isize, n: usize) -> isize { unimplemented!() }

  /// Converts from bool to isize , by turning false into 0 and true into 1.
  pub fn from(b: bool) -> isize { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with decimal digits.
  pub fn from_ascii_bytes(src: T) -> Result<isize, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with digits in a given base.
  pub fn from_ascii_bytes_radix( src: T, radix: u32, ) -> Result<isize, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: isize) -> isize { unimplemented!() }

  /// Creates an integer value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: [u8; 8]) -> isize { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: isize) -> isize { unimplemented!() }

  /// Creates an integer value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: [u8; 8]) -> isize { unimplemented!() }

  /// Creates an integer value from its memory representation as a byte array in native endianness.
  pub fn from_ne_bytes(bytes: [u8; 8]) -> isize { unimplemented!() }

  /// Parses an integer from a string slice with decimal digits.
  pub fn from_str(src: &str) -> Result<isize, ParseIntError> { unimplemented!() }

  /// Parses an integer from a string slice with digits in a given base.
  pub fn from_str_radix( src: &str, radix: u32, ) -> Result<isize, ParseIntError> { unimplemented!() }

  /// Use `isize::ge(&self, other: &isize)` to obtain `bool`.
  pub fn ge(&self, other: &isize) -> bool { unimplemented!() }

  /// Use `isize::gt(&self, other: &isize)` to obtain `bool`.
  pub fn gt(&self, other: &isize) -> bool { unimplemented!() }

  /// Use `isize::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `isize::hash_slice(data: &[isize], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[isize], state: &mut H) -> () { unimplemented!() }

  /// Returns the index of the highest bit set to one in self, or None if self is 0.
  pub fn highest_one(self) -> Option<u32> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn ilog(self, base: isize) -> u32 { unimplemented!() }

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
  pub fn isolate_highest_one(self) -> isize { unimplemented!() }

  /// Returns self with only the least significant bit set, or 0 if the input is 0.
  pub fn isolate_lowest_one(self) -> isize { unimplemented!() }

  /// Returns the integer square root of the number, rounded down.
  pub fn isqrt(self) -> isize { unimplemented!() }

  /// Use `isize::le(&self, other: &isize)` to obtain `bool`.
  pub fn le(&self, other: &isize) -> bool { unimplemented!() }

  /// Returns the number of leading ones in the binary representation of self.
  pub fn leading_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Returns the index of the lowest bit set to one in self, or None if self is 0.
  pub fn lowest_one(self) -> Option<u32> { unimplemented!() }

  /// Use `isize::lt(&self, other: &isize)` to obtain `bool`.
  pub fn lt(&self, other: &isize) -> bool { unimplemented!() }

  /// Use `isize::max(self, other: isize)` to obtain `isize`.
  pub fn max(self, other: isize) -> isize { unimplemented!() }

  /// New code should prefer to use isize::MAX instead.
  pub fn max_value() -> isize { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, rhs: isize) -> isize { unimplemented!() }

  /// Use `isize::min(self, other: isize)` to obtain `isize`.
  pub fn min(self, other: isize) -> isize { unimplemented!() }

  /// New code should prefer to use isize::MIN instead.
  pub fn min_value() -> isize { unimplemented!() }

  /// Use `isize::mul(self, other: isize)` to obtain `isize`.
  pub fn mul(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::mul_assign(&mut self, other: isize)` to obtain `()`.
  pub fn mul_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Use `isize::ne(&self, other: &isize)` to obtain `bool`.
  pub fn ne(&self, other: &isize) -> bool { unimplemented!() }

  /// Use `isize::neg(self)` to obtain `isize`.
  pub fn neg(self) -> isize { unimplemented!() }

  /// If rhs is positive, calculates the smallest value greater than or equal to self that is a multiple of rhs. If rhs is negative, calculates the largest value less than or equal to self that is a multiple of rhs.
  pub fn next_multiple_of(self, rhs: isize) -> isize { unimplemented!() }

  /// Use `isize::not(self)` to obtain `isize`.
  pub fn not(self) -> isize { unimplemented!() }

  /// Computes the absolute value of self.
  pub fn overflowing_abs(self) -> (isize, bool) { unimplemented!() }

  /// Calculates self + rhs.
  pub fn overflowing_add(self, rhs: isize) -> (isize, bool) { unimplemented!() }

  /// Calculates self + rhs with an unsigned rhs.
  pub fn overflowing_add_unsigned(self, rhs: usize) -> (isize, bool) { unimplemented!() }

  /// Calculates the divisor when self is divided by rhs.
  pub fn overflowing_div(self, rhs: isize) -> (isize, bool) { unimplemented!() }

  /// Calculates the quotient of Euclidean division self.div_euclid(rhs).
  pub fn overflowing_div_euclid(self, rhs: isize) -> (isize, bool) { unimplemented!() }

  /// Calculates the multiplication of self and rhs.
  pub fn overflowing_mul(self, rhs: isize) -> (isize, bool) { unimplemented!() }

  /// Negates self, overflowing if this is equal to the minimum value.
  pub fn overflowing_neg(self) -> (isize, bool) { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn overflowing_pow(self, exp: u32) -> (isize, bool) { unimplemented!() }

  /// Calculates the remainder when self is divided by rhs.
  pub fn overflowing_rem(self, rhs: isize) -> (isize, bool) { unimplemented!() }

  /// Overflowing Euclidean remainder. Calculates self.rem_euclid(rhs).
  pub fn overflowing_rem_euclid(self, rhs: isize) -> (isize, bool) { unimplemented!() }

  /// Shifts self left by rhs bits.
  pub fn overflowing_shl(self, rhs: u32) -> (isize, bool) { unimplemented!() }

  /// Shifts self right by rhs bits.
  pub fn overflowing_shr(self, rhs: u32) -> (isize, bool) { unimplemented!() }

  /// Calculates self - rhs.
  pub fn overflowing_sub(self, rhs: isize) -> (isize, bool) { unimplemented!() }

  /// Calculates self - rhs with an unsigned rhs.
  pub fn overflowing_sub_unsigned(self, rhs: usize) -> (isize, bool) { unimplemented!() }

  /// Use `isize::partial_cmp(&self, other: &isize)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &isize) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> isize { unimplemented!() }

  /// Use `isize::product(iter: I)` to obtain `isizewhere I: Iterator<Item = isize>,`.
  pub fn product(iter: I) -> isizewhere I: Iterator<Item = isize>, { unimplemented!() }

  /// Use `isize::rem(self, other: isize)` to obtain `isize`.
  pub fn rem(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::rem_assign(&mut self, other: isize)` to obtain `()`.
  pub fn rem_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Calculates the least nonnegative remainder of self when divided by rhs.
  pub fn rem_euclid(self, rhs: isize) -> isize { unimplemented!() }

  /// Reverses the order of bits in the integer. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> isize { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> isize { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> isize { unimplemented!() }

  /// Use `isize::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `isize`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> isize { unimplemented!() }

  /// Saturating absolute value. Computes self.abs(), returning MAX if self == MIN instead of overflowing.
  pub fn saturating_abs(self) -> isize { unimplemented!() }

  /// Saturating integer addition. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add(self, rhs: isize) -> isize { unimplemented!() }

  /// Saturating addition with an unsigned integer. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add_unsigned(self, rhs: usize) -> isize { unimplemented!() }

  /// Converts self to the target integer type, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_cast(self) -> Twhere T: BoundedCastFromInt<isize>, { unimplemented!() }

  /// Use `isize::saturating_cast_from(value: i8)` to obtain `isize`.
  pub fn saturating_cast_from(value: i8) -> isize { unimplemented!() }

  /// Saturating conversion of self to an unsigned integer of the same size.
  pub fn saturating_cast_unsigned(self) -> usize { unimplemented!() }

  /// Saturating integer division. Computes self / rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_div(self, rhs: isize) -> isize { unimplemented!() }

  /// Saturating integer multiplication. Computes self * rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_mul(self, rhs: isize) -> isize { unimplemented!() }

  /// Saturating integer negation. Computes -self, returning MAX if self == MIN instead of overflowing.
  pub fn saturating_neg(self) -> isize { unimplemented!() }

  /// Saturating integer exponentiation. Computes self.pow(exp), saturating at the numeric bounds instead of overflowing.
  pub fn saturating_pow(self, exp: u32) -> isize { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub(self, rhs: isize) -> isize { unimplemented!() }

  /// Saturating subtraction with an unsigned integer. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub_unsigned(self, rhs: usize) -> isize { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, saturating at numeric bounds instead of truncating.
  pub fn saturating_truncate(self) -> Targetwhere isize: TruncateTarget<Target>, { unimplemented!() }

  /// Use `isize::shl(self, other: isize)` to obtain `isize`.
  pub fn shl(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::shl_assign(&mut self, other: isize)` to obtain `()`.
  pub fn shl_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Exact shift left. Computes self << rhs as long as it can be reversed losslessly.
  pub fn shl_exact(self, rhs: u32) -> Option<isize> { unimplemented!() }

  /// Use `isize::shr(self, other: isize)` to obtain `isize`.
  pub fn shr(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::shr_assign(&mut self, other: isize)` to obtain `()`.
  pub fn shr_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Exact shift right. Computes self >> rhs as long as it can be reversed losslessly.
  pub fn shr_exact(self, rhs: u32) -> Option<isize> { unimplemented!() }

  /// Returns a number representing sign of self.
  pub fn signum(self) -> isize { unimplemented!() }

  /// Use `isize::steps_between(start: &isize, end: &isize)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(start: &isize, end: &isize) -> (usize, Option<usize>) { unimplemented!() }

  /// Strict absolute value. Computes self.abs(), panicking if self == MIN.
  pub fn strict_abs(self) -> isize { unimplemented!() }

  /// Strict integer addition. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add(self, rhs: isize) -> isize { unimplemented!() }

  /// Strict addition with an unsigned integer. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add_unsigned(self, rhs: usize) -> isize { unimplemented!() }

  /// Converts self to the target integer type, panicking if the value is not representable by the target type.
  pub fn strict_cast(self) -> Twhere T: CheckedCastFromInt<isize>, { unimplemented!() }

  /// Use `isize::strict_cast_from(value: i8)` to obtain `isize`.
  pub fn strict_cast_from(value: i8) -> isize { unimplemented!() }

  /// Strict conversion of self to an unsigned integer of the same size, which panics if self is negative.
  pub fn strict_cast_unsigned(self) -> usize { unimplemented!() }

  /// Strict integer division. Computes self / rhs, panicking if overflow occurred.
  pub fn strict_div(self, rhs: isize) -> isize { unimplemented!() }

  /// Strict Euclidean division. Computes self.div_euclid(rhs), panicking if overflow occurred.
  pub fn strict_div_euclid(self, rhs: isize) -> isize { unimplemented!() }

  /// Strict integer multiplication. Computes self * rhs, panicking if overflow occurred.
  pub fn strict_mul(self, rhs: isize) -> isize { unimplemented!() }

  /// Strict negation. Computes -self, panicking if self == MIN.
  pub fn strict_neg(self) -> isize { unimplemented!() }

  /// Strict exponentiation. Computes self.pow(exp), panicking if overflow occurred.
  pub fn strict_pow(self, exp: u32) -> isize { unimplemented!() }

  /// Strict integer remainder. Computes self % rhs, panicking if the division results in overflow.
  pub fn strict_rem(self, rhs: isize) -> isize { unimplemented!() }

  /// Strict Euclidean remainder. Computes self.rem_euclid(rhs), panicking if the division results in overflow.
  pub fn strict_rem_euclid(self, rhs: isize) -> isize { unimplemented!() }

  /// Strict shift left. Computes self << rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shl(self, rhs: u32) -> isize { unimplemented!() }

  /// Strict shift right. Computes self >> rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shr(self, rhs: u32) -> isize { unimplemented!() }

  /// Strict integer subtraction. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub(self, rhs: isize) -> isize { unimplemented!() }

  /// Strict subtraction with an unsigned integer. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub_unsigned(self, rhs: usize) -> isize { unimplemented!() }

  /// Use `isize::sub(self, other: isize)` to obtain `isize`.
  pub fn sub(self, other: isize) -> isize { unimplemented!() }

  /// Use `isize::sub_assign(&mut self, other: isize)` to obtain `()`.
  pub fn sub_assign(&mut self, other: isize) -> () { unimplemented!() }

  /// Use `isize::sum(iter: I)` to obtain `isizewhere I: Iterator<Item = isize>,`.
  pub fn sum(iter: I) -> isizewhere I: Iterator<Item = isize>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> isize { unimplemented!() }

  /// Swaps bytes of self on little endian targets.
  pub fn to_be(self) -> isize { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> [u8 { unimplemented!() }

  /// Swaps bytes of self on big endian targets.
  pub fn to_le(self) -> isize { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> [u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> [u8 { unimplemented!() }

  /// Use `isize::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `isize::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing ones in the binary representation of self.
  pub fn trailing_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, preserving the least significant bits.
  pub fn truncate(self) -> Targetwhere isize: TruncateTarget<Target>, { unimplemented!() }

  /// Tries to create the target number type from a source number type. This never returns an error.
  pub fn try_from(value: i32) -> Result<isize, <isize as TryFrom<i32>>::Error> { unimplemented!() }

  /// Use `isize::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `isize::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Unbounded shift left. Computes self << rhs, without bounding the value of rhs.
  pub fn unbounded_shl(self, rhs: u32) -> isize { unimplemented!() }

  /// Unbounded shift right. Computes self >> rhs, without bounding the value of rhs.
  pub fn unbounded_shr(self, rhs: u32) -> isize { unimplemented!() }

  /// Unchecked integer addition. Computes self + rhs, assuming overflow cannot occur.
  pub fn unchecked_add(self, rhs: isize) -> isize { unimplemented!() }

  /// Converts self to the target integer type, assuming the value is representable by the target type.
  pub fn unchecked_cast(self) -> Twhere T: CheckedCastFromInt<isize>, { unimplemented!() }

  /// Use `isize::unchecked_cast_from(value: i8)` to obtain `isize`.
  pub fn unchecked_cast_from(value: i8) -> isize { unimplemented!() }

  /// Unchecked integer division without remainder. Computes self / rhs.
  pub fn unchecked_div_exact(self, rhs: isize) -> isize { unimplemented!() }

  /// Unchecked integer multiplication. Computes self * rhs, assuming overflow cannot occur.
  pub fn unchecked_mul(self, rhs: isize) -> isize { unimplemented!() }

  /// Unchecked negation. Computes -self, assuming overflow cannot occur.
  pub fn unchecked_neg(self) -> isize { unimplemented!() }

  /// Unchecked shift left. Computes self << rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shl(self, rhs: u32) -> isize { unimplemented!() }

  /// Unchecked exact shift left. Computes self << rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than isize::BITS.
  pub fn unchecked_shl_exact(self, rhs: u32) -> isize { unimplemented!() }

  /// Unchecked shift right. Computes self >> rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shr(self, rhs: u32) -> isize { unimplemented!() }

  /// Unchecked exact shift right. Computes self >> rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than isize::BITS.
  pub fn unchecked_shr_exact(self, rhs: u32) -> isize { unimplemented!() }

  /// Unchecked integer subtraction. Computes self - rhs, assuming overflow cannot occur.
  pub fn unchecked_sub(self, rhs: isize) -> isize { unimplemented!() }

  /// Computes the absolute value of self without any wrapping or panicking.
  pub fn unsigned_abs(self) -> usize { unimplemented!() }

  /// Widen to an integer of the same size or larger, preserving its value.
  pub fn widen(self) -> Targetwhere isize: WidenTarget<Target>, { unimplemented!() }

  /// Wrapping (modular) absolute value. Computes self.abs(), wrapping around at the boundary of the type.
  pub fn wrapping_abs(self) -> isize { unimplemented!() }

  /// Wrapping (modular) addition. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add(self, rhs: isize) -> isize { unimplemented!() }

  /// Wrapping (modular) addition with an unsigned integer. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add_unsigned(self, rhs: usize) -> isize { unimplemented!() }

  /// Converts self to the target integer type, wrapping around at the boundary of the target type.
  pub fn wrapping_cast(self) -> Twhere T: BoundedCastFromInt<isize>, { unimplemented!() }

  /// Use `isize::wrapping_cast_from(value: i8)` to obtain `isize`.
  pub fn wrapping_cast_from(value: i8) -> isize { unimplemented!() }

  /// Wrapping (modular) division. Computes self / rhs, wrapping around at the boundary of the type.
  pub fn wrapping_div(self, rhs: isize) -> isize { unimplemented!() }

  /// Wrapping Euclidean division. Computes self.div_euclid(rhs), wrapping around at the boundary of the type.
  pub fn wrapping_div_euclid(self, rhs: isize) -> isize { unimplemented!() }

  /// Wrapping (modular) multiplication. Computes self * rhs, wrapping around at the boundary of the type.
  pub fn wrapping_mul(self, rhs: isize) -> isize { unimplemented!() }

  /// Wrapping (modular) negation. Computes -self, wrapping around at the boundary of the type.
  pub fn wrapping_neg(self) -> isize { unimplemented!() }

  /// Wrapping (modular) exponentiation. Computes self.pow(exp), wrapping around at the boundary of the type.
  pub fn wrapping_pow(self, exp: u32) -> isize { unimplemented!() }

  /// Wrapping (modular) remainder. Computes self % rhs, wrapping around at the boundary of the type.
  pub fn wrapping_rem(self, rhs: isize) -> isize { unimplemented!() }

  /// Wrapping Euclidean remainder. Computes self.rem_euclid(rhs), wrapping around at the boundary of the type.
  pub fn wrapping_rem_euclid(self, rhs: isize) -> isize { unimplemented!() }

  /// Panic-free bitwise shift-left; yields self << mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shl(self, rhs: u32) -> isize { unimplemented!() }

  /// Panic-free bitwise shift-right; yields self >> mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shr(self, rhs: u32) -> isize { unimplemented!() }

  /// Wrapping (modular) subtraction. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub(self, rhs: isize) -> isize { unimplemented!() }

  /// Wrapping (modular) subtraction with an unsigned integer. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub_unsigned(self, rhs: usize) -> isize { unimplemented!() }

}
