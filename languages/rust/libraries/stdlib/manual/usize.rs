/// The pointer-sized unsigned integer type.
impl usize {

  /// Computes the absolute difference between self and other.
  pub fn abs_diff(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::add(self, other: usize)` to obtain `usize`.
  pub fn add(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::add_assign(&mut self, other: usize)` to obtain `()`.
  pub fn add_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Use `usize::backward(start: usize, n: usize)` to obtain `usize`.
  pub fn backward(start: usize, n: usize) -> usize { unimplemented!() }

  /// Use `usize::backward_checked(start: usize, n: usize)` to obtain `Option<usize>`.
  pub fn backward_checked(start: usize, n: usize) -> Option<usize> { unimplemented!() }

  /// Use `usize::backward_overflowing(start: usize, n: usize)` to obtain `(usize, bool)`.
  pub fn backward_overflowing(start: usize, n: usize) -> (usize, bool) { unimplemented!() }

  /// Use `usize::backward_unchecked(start: usize, n: usize)` to obtain `usize`.
  pub fn backward_unchecked(start: usize, n: usize) -> usize { unimplemented!() }

  /// Returns the minimum number of bits required to represent self.
  pub fn bit_width(self) -> u32 { unimplemented!() }

  /// Use `usize::bitand(self, rhs: usize)` to obtain `usize`.
  pub fn bitand(self, rhs: usize) -> usize { unimplemented!() }

  /// Use `usize::bitand_assign(&mut self, other: usize)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Use `usize::bitor(self, rhs: usize)` to obtain `usize`.
  pub fn bitor(self, rhs: usize) -> usize { unimplemented!() }

  /// Use `usize::bitor_assign(&mut self, other: usize)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Use `usize::bitxor(self, other: usize)` to obtain `usize`.
  pub fn bitxor(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::bitxor_assign(&mut self, other: usize)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Use `usize::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `usize::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calculates self − rhs − borrow and returns a tuple containing the difference and the output borrow.
  pub fn borrowing_sub(self, rhs: usize, borrow: bool) -> (usize, bool) { unimplemented!() }

  /// Calculates self + rhs + carry and returns a tuple containing the sum and the output carry (in that order).
  pub fn carrying_add(self, rhs: usize, carry: bool) -> (usize, bool) { unimplemented!() }

  /// Calculates the “full carryless multiplication” without the possibility to overflow.
  pub fn carrying_carryless_mul( self, rhs: usize, carry: usize, ) -> (usize, usize) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry without the possibility to overflow.
  pub fn carrying_mul(self, rhs: usize, carry: usize) -> (usize, usize) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry + add.
  pub fn carrying_mul_add( self, rhs: usize, carry: usize, add: usize, ) -> (usize, usize) { unimplemented!() }

  /// Performs a carry-less multiplication, returning the lower bits.
  pub fn carryless_mul(self, rhs: usize) -> usize { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as a signed integer of the same size.
  pub fn cast_signed(self) -> isize { unimplemented!() }

  /// Checked integer addition. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Checked addition with a signed integer. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add_signed(self, rhs: isize) -> Option<usize> { unimplemented!() }

  /// Converts self to the target integer type, returning None if the value is not representable by the target type.
  pub fn checked_cast(self) -> Option<T>where T: CheckedCastFromInt<usize>, { unimplemented!() }

  /// Use `usize::checked_cast_from(value: i8)` to obtain `Option<usize>`.
  pub fn checked_cast_from(value: i8) -> Option<usize> { unimplemented!() }

  /// Checked conversion of self to a signed integer of the same size, returning None if self is larger than the signed integer’s maximum value.
  pub fn checked_cast_signed(self) -> Option<isize> { unimplemented!() }

  /// Checked integer division. Computes self / rhs, returning None if rhs == 0.
  pub fn checked_div(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Checked Euclidean division. Computes self.div_euclid(rhs), returning None if rhs == 0.
  pub fn checked_div_euclid(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Checked integer division without remainder. Computes self / rhs, returning None if rhs == 0 or if self % rhs != 0.
  pub fn checked_div_exact(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn checked_ilog(self, base: usize) -> Option<u32> { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn checked_ilog10(self) -> Option<u32> { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn checked_ilog2(self) -> Option<u32> { unimplemented!() }

  /// Checked integer multiplication. Computes self * rhs, returning None if overflow occurred.
  pub fn checked_mul(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Checked negation. Computes -self, returning None unless self == 0.
  pub fn checked_neg(self) -> Option<usize> { unimplemented!() }

  /// Calculates the smallest value greater than or equal to self that is a multiple of rhs. Returns None if rhs is zero or the operation would result in overflow.
  pub fn checked_next_multiple_of(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self. If the next power of two is greater than the type’s maximum value, None is returned, otherwise the power of two is wrapped in Some.
  pub fn checked_next_power_of_two(self) -> Option<usize> { unimplemented!() }

  /// Checked exponentiation. Computes self.pow(exp), returning None if overflow occurred.
  pub fn checked_pow(self, exp: u32) -> Option<usize> { unimplemented!() }

  /// Checked integer remainder. Computes self % rhs, returning None if rhs == 0.
  pub fn checked_rem(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Checked Euclidean modulo. Computes self.rem_euclid(rhs), returning None if rhs == 0.
  pub fn checked_rem_euclid(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Checked shift left. Computes self << rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shl(self, rhs: u32) -> Option<usize> { unimplemented!() }

  /// Checked shift right. Computes self >> rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shr(self, rhs: u32) -> Option<usize> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs and checks if the result fits into an isize, returning None if overflow occurred.
  pub fn checked_signed_diff(self, rhs: usize) -> Option<isize> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Checked subtraction with a signed integer. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub_signed(self, rhs: isize) -> Option<usize> { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, returning None if the value is outside the bounds of the smaller type.
  pub fn checked_truncate(self) -> Option<Target>where usize: TruncateTarget<Target>, { unimplemented!() }

  /// Use `usize::clamp(self, min: usize, max: usize)` to obtain `usize`.
  pub fn clamp(self, min: usize, max: usize) -> usize { unimplemented!() }

  /// Use `usize::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `usize::clone(&self)` to obtain `usize`.
  pub fn clone(&self) -> usize { unimplemented!() }

  /// Use `usize::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `usize::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `usize::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `usize::cmp(&self, other: &usize)` to obtain `Ordering`.
  pub fn cmp(&self, other: &usize) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Returns the default value of 0
  pub fn default() -> usize { unimplemented!() }

  /// Returns an integer with the least significant bits of self distributed to the bit locations specified by mask.
  pub fn deposit_bits(self, mask: usize) -> usize { unimplemented!() }

  /// Use `usize::disjoint_bitor(self, other: usize)` to obtain `usize`.
  pub fn disjoint_bitor(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::div(self, other: usize)` to obtain `usize`.
  pub fn div(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::div_assign(&mut self, other: usize)` to obtain `()`.
  pub fn div_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards positive infinity.
  pub fn div_ceil(self, rhs: usize) -> usize { unimplemented!() }

  /// Performs Euclidean division.
  pub fn div_euclid(self, rhs: usize) -> usize { unimplemented!() }

  /// Integer division without remainder. Computes self / rhs, returning None if self % rhs != 0.
  pub fn div_exact(self, rhs: usize) -> Option<usize> { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards negative infinity.
  pub fn div_floor(self, rhs: usize) -> usize { unimplemented!() }

  /// Use `usize::eq(&self, other: &usize)` to obtain `bool`.
  pub fn eq(&self, other: &usize) -> bool { unimplemented!() }

  /// Returns an integer with the bit locations specified by mask packed contiguously into the least significant bits of the result.
  pub fn extract_bits(self, mask: usize) -> usize { unimplemented!() }

  /// Format unsigned integers in the radix.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Formats this integer as an unsigned decimal number, using the memory pointed to by buf as storage for the returned string slice.
  pub fn format_into(self, buf: &mut NumBuffer<usize>) -> &str { unimplemented!() }

  /// Use `usize::forward(start: usize, n: usize)` to obtain `usize`.
  pub fn forward(start: usize, n: usize) -> usize { unimplemented!() }

  /// Use `usize::forward_checked(start: usize, n: usize)` to obtain `Option<usize>`.
  pub fn forward_checked(start: usize, n: usize) -> Option<usize> { unimplemented!() }

  /// Use `usize::forward_overflowing(start: usize, n: usize)` to obtain `(usize, bool)`.
  pub fn forward_overflowing(start: usize, n: usize) -> (usize, bool) { unimplemented!() }

  /// Use `usize::forward_unchecked(start: usize, n: usize)` to obtain `usize`.
  pub fn forward_unchecked(start: usize, n: usize) -> usize { unimplemented!() }

  /// Use `usize::from(align: Alignment)` to obtain `usize`.
  pub fn from(align: Alignment) -> usize { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with decimal digits.
  pub fn from_ascii_bytes(src: T) -> Result<usize, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with digits in a given base.
  pub fn from_ascii_bytes_radix( src: T, radix: u32, ) -> Result<usize, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: usize) -> usize { unimplemented!() }

  /// Creates a native endian integer value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: [u8; 8]) -> usize { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: usize) -> usize { unimplemented!() }

  /// Creates a native endian integer value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: [u8; 8]) -> usize { unimplemented!() }

  /// Creates a native endian integer value from its memory representation as a byte array in native endianness.
  pub fn from_ne_bytes(bytes: [u8; 8]) -> usize { unimplemented!() }

  /// Parses an integer from a string slice with decimal digits.
  pub fn from_str(src: &str) -> Result<usize, ParseIntError> { unimplemented!() }

  /// Parses an integer from a string slice with digits in a given base.
  pub fn from_str_radix( src: &str, radix: u32, ) -> Result<usize, ParseIntError> { unimplemented!() }

  /// Performs a left funnel shift.
  pub fn funnel_shl(self, right: usize, n: u32) -> usize { unimplemented!() }

  /// Performs a right funnel shift.
  pub fn funnel_shr(self, right: usize, n: u32) -> usize { unimplemented!() }

  /// Use `usize::ge(&self, other: &usize)` to obtain `bool`.
  pub fn ge(&self, other: &usize) -> bool { unimplemented!() }

  /// Use `usize::get(self, slice: &ByteStr)` to obtain `Option<&<usize as SliceIndex<ByteStr>>::Output>`.
  pub fn get(self, slice: &ByteStr) -> Option<&<usize as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `usize::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <usize as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <usize as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `usize::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <usize as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <usize as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `usize::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <usize as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <usize as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `usize::gt(&self, other: &usize)` to obtain `bool`.
  pub fn gt(&self, other: &usize) -> bool { unimplemented!() }

  /// Use `usize::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `usize::hash_slice(data: &[usize], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[usize], state: &mut H) -> () { unimplemented!() }

  /// Returns the index of the highest bit set to one in self, or None if self is 0.
  pub fn highest_one(self) -> Option<u32> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn ilog(self, base: usize) -> u32 { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn ilog10(self) -> u32 { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn ilog2(self) -> u32 { unimplemented!() }

  /// Use `usize::index(&self, idx: usize)` to obtain `&u8`.
  pub fn index(&self, idx: usize) -> &u8 { unimplemented!() }

  /// Use `usize::index_mut(&mut self, idx: usize)` to obtain `&mut u8`.
  pub fn index_mut(&mut self, idx: usize) -> &mut u8 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if self is an integer multiple of rhs, and false otherwise.
  pub fn is_multiple_of(self, rhs: usize) -> bool { unimplemented!() }

  /// Returns true if and only if self == 2^k for some unsigned integer k.
  pub fn is_power_of_two(self) -> bool { unimplemented!() }

  /// Returns self with only the most significant bit set, or 0 if the input is 0.
  pub fn isolate_highest_one(self) -> usize { unimplemented!() }

  /// Returns self with only the least significant bit set, or 0 if the input is 0.
  pub fn isolate_lowest_one(self) -> usize { unimplemented!() }

  /// Returns the square root of the number, rounded down.
  pub fn isqrt(self) -> usize { unimplemented!() }

  /// Use `usize::le(&self, other: &usize)` to obtain `bool`.
  pub fn le(&self, other: &usize) -> bool { unimplemented!() }

  /// Returns the number of leading ones in the binary representation of self.
  pub fn leading_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Returns the index of the lowest bit set to one in self, or None if self is 0.
  pub fn lowest_one(self) -> Option<u32> { unimplemented!() }

  /// Use `usize::lt(&self, other: &usize)` to obtain `bool`.
  pub fn lt(&self, other: &usize) -> bool { unimplemented!() }

  /// Use `usize::max(self, other: usize)` to obtain `usize`.
  pub fn max(self, other: usize) -> usize { unimplemented!() }

  /// New code should prefer to use usize::MAX instead.
  pub fn max_value() -> usize { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, rhs: usize) -> usize { unimplemented!() }

  /// Use `usize::min(self, other: usize)` to obtain `usize`.
  pub fn min(self, other: usize) -> usize { unimplemented!() }

  /// New code should prefer to use usize::MIN instead.
  pub fn min_value() -> usize { unimplemented!() }

  /// Use `usize::mul(self, other: usize)` to obtain `usize`.
  pub fn mul(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::mul_assign(&mut self, other: usize)` to obtain `()`.
  pub fn mul_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Use `usize::ne(&self, other: &usize)` to obtain `bool`.
  pub fn ne(&self, other: &usize) -> bool { unimplemented!() }

  /// Calculates the smallest value greater than or equal to self that is a multiple of rhs.
  pub fn next_multiple_of(self, rhs: usize) -> usize { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self.
  pub fn next_power_of_two(self) -> usize { unimplemented!() }

  /// Use `usize::not(self)` to obtain `usize`.
  pub fn not(self) -> usize { unimplemented!() }

  /// Calculates self + rhs.
  pub fn overflowing_add(self, rhs: usize) -> (usize, bool) { unimplemented!() }

  /// Calculates self + rhs with a signed rhs.
  pub fn overflowing_add_signed(self, rhs: isize) -> (usize, bool) { unimplemented!() }

  /// Calculates the divisor when self is divided by rhs.
  pub fn overflowing_div(self, rhs: usize) -> (usize, bool) { unimplemented!() }

  /// Calculates the quotient of Euclidean division self.div_euclid(rhs).
  pub fn overflowing_div_euclid(self, rhs: usize) -> (usize, bool) { unimplemented!() }

  /// Calculates the multiplication of self and rhs.
  pub fn overflowing_mul(self, rhs: usize) -> (usize, bool) { unimplemented!() }

  /// Negates self in an overflowing fashion.
  pub fn overflowing_neg(self) -> (usize, bool) { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn overflowing_pow(self, exp: u32) -> (usize, bool) { unimplemented!() }

  /// Calculates the remainder when self is divided by rhs.
  pub fn overflowing_rem(self, rhs: usize) -> (usize, bool) { unimplemented!() }

  /// Calculates the remainder self.rem_euclid(rhs) as if by Euclidean division.
  pub fn overflowing_rem_euclid(self, rhs: usize) -> (usize, bool) { unimplemented!() }

  /// Shifts self left by rhs bits.
  pub fn overflowing_shl(self, rhs: u32) -> (usize, bool) { unimplemented!() }

  /// Shifts self right by rhs bits.
  pub fn overflowing_shr(self, rhs: u32) -> (usize, bool) { unimplemented!() }

  /// Calculates self - rhs.
  pub fn overflowing_sub(self, rhs: usize) -> (usize, bool) { unimplemented!() }

  /// Calculates self - rhs with a signed rhs
  pub fn overflowing_sub_signed(self, rhs: isize) -> (usize, bool) { unimplemented!() }

  /// Use `usize::partial_cmp(&self, other: &usize)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &usize) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> usize { unimplemented!() }

  /// Use `usize::product(iter: I)` to obtain `usizewhere I: Iterator<Item = usize>,`.
  pub fn product(iter: I) -> usizewhere I: Iterator<Item = usize>, { unimplemented!() }

  /// Use `usize::rem(self, other: usize)` to obtain `usize`.
  pub fn rem(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::rem_assign(&mut self, other: usize)` to obtain `()`.
  pub fn rem_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Calculates the least remainder of self when divided by rhs.
  pub fn rem_euclid(self, rhs: usize) -> usize { unimplemented!() }

  /// Reverses the order of bits in the integer. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> usize { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> usize { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> usize { unimplemented!() }

  /// Use `usize::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `usize`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> usize { unimplemented!() }

  /// Saturating integer addition. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add(self, rhs: usize) -> usize { unimplemented!() }

  /// Saturating addition with a signed integer. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add_signed(self, rhs: isize) -> usize { unimplemented!() }

  /// Converts self to the target integer type, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_cast(self) -> Twhere T: BoundedCastFromInt<usize>, { unimplemented!() }

  /// Use `usize::saturating_cast_from(value: i8)` to obtain `usize`.
  pub fn saturating_cast_from(value: i8) -> usize { unimplemented!() }

  /// Saturating conversion of self to a signed integer of the same size.
  pub fn saturating_cast_signed(self) -> isize { unimplemented!() }

  /// Saturating integer division. Computes self / rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_div(self, rhs: usize) -> usize { unimplemented!() }

  /// Saturating integer multiplication. Computes self * rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_mul(self, rhs: usize) -> usize { unimplemented!() }

  /// Saturating integer exponentiation. Computes self.pow(exp), saturating at the numeric bounds instead of overflowing.
  pub fn saturating_pow(self, exp: u32) -> usize { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub(self, rhs: usize) -> usize { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub_signed(self, rhs: isize) -> usize { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, saturating at numeric bounds instead of truncating.
  pub fn saturating_truncate(self) -> Targetwhere usize: TruncateTarget<Target>, { unimplemented!() }

  /// Use `usize::shl(self, other: usize)` to obtain `usize`.
  pub fn shl(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::shl_assign(&mut self, other: usize)` to obtain `()`.
  pub fn shl_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Exact shift left. Computes self << rhs as long as it can be reversed losslessly.
  pub fn shl_exact(self, rhs: u32) -> Option<usize> { unimplemented!() }

  /// Use `usize::shr(self, other: usize)` to obtain `usize`.
  pub fn shr(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::shr_assign(&mut self, other: usize)` to obtain `()`.
  pub fn shr_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Exact shift right. Computes self >> rhs as long as it can be reversed losslessly.
  pub fn shr_exact(self, rhs: u32) -> Option<usize> { unimplemented!() }

  /// Use `usize::steps_between(start: &usize, end: &usize)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(start: &usize, end: &usize) -> (usize, Option<usize>) { unimplemented!() }

  /// Strict integer addition. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add(self, rhs: usize) -> usize { unimplemented!() }

  /// Strict addition with a signed integer. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add_signed(self, rhs: isize) -> usize { unimplemented!() }

  /// Converts self to the target integer type, panicking if the value is not representable by the target type.
  pub fn strict_cast(self) -> Twhere T: CheckedCastFromInt<usize>, { unimplemented!() }

  /// Use `usize::strict_cast_from(value: i8)` to obtain `usize`.
  pub fn strict_cast_from(value: i8) -> usize { unimplemented!() }

  /// Strict conversion of self to a signed integer of the same size, which panics if self is larger than the signed integer’s maximum value.
  pub fn strict_cast_signed(self) -> isize { unimplemented!() }

  /// Strict integer division. Computes self / rhs.
  pub fn strict_div(self, rhs: usize) -> usize { unimplemented!() }

  /// Strict Euclidean division. Computes self.div_euclid(rhs).
  pub fn strict_div_euclid(self, rhs: usize) -> usize { unimplemented!() }

  /// Strict integer multiplication. Computes self * rhs, panicking if overflow occurred.
  pub fn strict_mul(self, rhs: usize) -> usize { unimplemented!() }

  /// Strict negation. Computes -self, panicking unless self == 0.
  pub fn strict_neg(self) -> usize { unimplemented!() }

  /// Strict exponentiation. Computes self.pow(exp), panicking if overflow occurred.
  pub fn strict_pow(self, exp: u32) -> usize { unimplemented!() }

  /// Strict integer remainder. Computes self % rhs.
  pub fn strict_rem(self, rhs: usize) -> usize { unimplemented!() }

  /// Strict Euclidean modulo. Computes self.rem_euclid(rhs).
  pub fn strict_rem_euclid(self, rhs: usize) -> usize { unimplemented!() }

  /// Strict shift left. Computes self << rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shl(self, rhs: u32) -> usize { unimplemented!() }

  /// Strict shift right. Computes self >> rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shr(self, rhs: u32) -> usize { unimplemented!() }

  /// Strict integer subtraction. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub(self, rhs: usize) -> usize { unimplemented!() }

  /// Strict subtraction with a signed integer. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub_signed(self, rhs: isize) -> usize { unimplemented!() }

  /// Use `usize::sub(self, other: usize)` to obtain `usize`.
  pub fn sub(self, other: usize) -> usize { unimplemented!() }

  /// Use `usize::sub_assign(&mut self, other: usize)` to obtain `()`.
  pub fn sub_assign(&mut self, other: usize) -> () { unimplemented!() }

  /// Use `usize::sum(iter: I)` to obtain `usizewhere I: Iterator<Item = usize>,`.
  pub fn sum(iter: I) -> usizewhere I: Iterator<Item = usize>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> usize { unimplemented!() }

  /// Converts self to big endian from the target’s endianness.
  pub fn to_be(self) -> usize { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> [u8 { unimplemented!() }

  /// Converts self to little endian from the target’s endianness.
  pub fn to_le(self) -> usize { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> [u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> [u8 { unimplemented!() }

  /// Use `usize::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `usize::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing ones in the binary representation of self.
  pub fn trailing_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, preserving the least significant bits.
  pub fn truncate(self) -> Targetwhere usize: TruncateTarget<Target>, { unimplemented!() }

  /// Tries to convert a char into a usize.
  pub fn try_from(c: char) -> Result<usize, <usize as TryFrom<char>>::Error> { unimplemented!() }

  /// Use `usize::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `usize::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Unbounded shift left. Computes self << rhs, without bounding the value of rhs.
  pub fn unbounded_shl(self, rhs: u32) -> usize { unimplemented!() }

  /// Unbounded shift right. Computes self >> rhs, without bounding the value of rhs.
  pub fn unbounded_shr(self, rhs: u32) -> usize { unimplemented!() }

  /// Unchecked integer addition. Computes self + rhs, assuming overflow cannot occur.
  pub fn unchecked_add(self, rhs: usize) -> usize { unimplemented!() }

  /// Converts self to the target integer type, assuming the value is representable by the target type.
  pub fn unchecked_cast(self) -> Twhere T: CheckedCastFromInt<usize>, { unimplemented!() }

  /// Use `usize::unchecked_cast_from(value: i8)` to obtain `usize`.
  pub fn unchecked_cast_from(value: i8) -> usize { unimplemented!() }

  /// Same value as self | other, but UB if any bit position is set in both inputs.
  pub fn unchecked_disjoint_bitor(self, other: usize) -> usize { unimplemented!() }

  /// Unchecked integer division without remainder. Computes self / rhs.
  pub fn unchecked_div_exact(self, rhs: usize) -> usize { unimplemented!() }

  /// Unchecked funnel shift left.
  pub fn unchecked_funnel_shl(self, right: usize, n: u32) -> usize { unimplemented!() }

  /// Unchecked funnel shift right.
  pub fn unchecked_funnel_shr(self, right: usize, n: u32) -> usize { unimplemented!() }

  /// Unchecked integer multiplication. Computes self * rhs, assuming overflow cannot occur.
  pub fn unchecked_mul(self, rhs: usize) -> usize { unimplemented!() }

  /// Unchecked shift left. Computes self << rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shl(self, rhs: u32) -> usize { unimplemented!() }

  /// Unchecked exact shift left. Computes self << rhs, assuming the operation can be losslessly reversed rhs cannot be larger than usize::BITS.
  pub fn unchecked_shl_exact(self, rhs: u32) -> usize { unimplemented!() }

  /// Unchecked shift right. Computes self >> rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shr(self, rhs: u32) -> usize { unimplemented!() }

  /// Unchecked exact shift right. Computes self >> rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than usize::BITS.
  pub fn unchecked_shr_exact(self, rhs: u32) -> usize { unimplemented!() }

  /// Unchecked integer subtraction. Computes self - rhs, assuming overflow cannot occur.
  pub fn unchecked_sub(self, rhs: usize) -> usize { unimplemented!() }

  /// Widen to an integer of the same size or larger, preserving its value.
  pub fn widen(self) -> Targetwhere usize: WidenTarget<Target>, { unimplemented!() }

  /// Wrapping (modular) addition. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add(self, rhs: usize) -> usize { unimplemented!() }

  /// Wrapping (modular) addition with a signed integer. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add_signed(self, rhs: isize) -> usize { unimplemented!() }

  /// Converts self to the target integer type, wrapping around at the boundary of the target type.
  pub fn wrapping_cast(self) -> Twhere T: BoundedCastFromInt<usize>, { unimplemented!() }

  /// Use `usize::wrapping_cast_from(value: i8)` to obtain `usize`.
  pub fn wrapping_cast_from(value: i8) -> usize { unimplemented!() }

  /// Wrapping (modular) division. Computes self / rhs.
  pub fn wrapping_div(self, rhs: usize) -> usize { unimplemented!() }

  /// Wrapping Euclidean division. Computes self.div_euclid(rhs).
  pub fn wrapping_div_euclid(self, rhs: usize) -> usize { unimplemented!() }

  /// Wrapping (modular) multiplication. Computes self * rhs, wrapping around at the boundary of the type.
  pub fn wrapping_mul(self, rhs: usize) -> usize { unimplemented!() }

  /// Wrapping (modular) negation. Computes -self, wrapping around at the boundary of the type.
  pub fn wrapping_neg(self) -> usize { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to n. If the next power of two is greater than the type’s maximum value, the return value is wrapped to 0.
  pub fn wrapping_next_power_of_two(self) -> usize { unimplemented!() }

  /// Wrapping (modular) exponentiation. Computes self.pow(exp), wrapping around at the boundary of the type.
  pub fn wrapping_pow(self, exp: u32) -> usize { unimplemented!() }

  /// Wrapping (modular) remainder. Computes self % rhs.
  pub fn wrapping_rem(self, rhs: usize) -> usize { unimplemented!() }

  /// Wrapping Euclidean modulo. Computes self.rem_euclid(rhs).
  pub fn wrapping_rem_euclid(self, rhs: usize) -> usize { unimplemented!() }

  /// Panic-free bitwise shift-left; yields self << mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shl(self, rhs: u32) -> usize { unimplemented!() }

  /// Panic-free bitwise shift-right; yields self >> mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shr(self, rhs: u32) -> usize { unimplemented!() }

  /// Wrapping (modular) subtraction. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub(self, rhs: usize) -> usize { unimplemented!() }

  /// Wrapping (modular) subtraction with a signed integer. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub_signed(self, rhs: isize) -> usize { unimplemented!() }

}
