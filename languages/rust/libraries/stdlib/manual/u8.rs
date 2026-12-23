/// The 8-bit unsigned integer type.
impl u8 {

  /// Computes the absolute difference between self and other.
  pub fn abs_diff(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::add(self, other: u8)` to obtain `u8`.
  pub fn add(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::add_assign(&mut self, other: u8)` to obtain `()`.
  pub fn add_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// If the value of this byte is within the ASCII range, returns it as an ASCII character. Otherwise, returns None.
  pub fn as_ascii(&self) -> Option<AsciiChar> { unimplemented!() }

  /// Converts this byte to an ASCII character, without checking whether or not it’s valid.
  pub fn as_ascii_unchecked(&self) -> AsciiChar { unimplemented!() }

  /// Use `u8::backward(start: u8, n: usize)` to obtain `u8`.
  pub fn backward(start: u8, n: usize) -> u8 { unimplemented!() }

  /// Use `u8::backward_checked(start: u8, n: usize)` to obtain `Option<u8>`.
  pub fn backward_checked(start: u8, n: usize) -> Option<u8> { unimplemented!() }

  /// Use `u8::backward_overflowing(start: u8, n: usize)` to obtain `(u8, bool)`.
  pub fn backward_overflowing(start: u8, n: usize) -> (u8, bool) { unimplemented!() }

  /// Use `u8::backward_unchecked(start: u8, n: usize)` to obtain `u8`.
  pub fn backward_unchecked(start: u8, n: usize) -> u8 { unimplemented!() }

  /// Returns the minimum number of bits required to represent self.
  pub fn bit_width(self) -> u32 { unimplemented!() }

  /// Use `u8::bitand(self, rhs: u8)` to obtain `u8`.
  pub fn bitand(self, rhs: u8) -> u8 { unimplemented!() }

  /// Use `u8::bitand_assign(&mut self, other: u8)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Use `u8::bitor(self, rhs: u8)` to obtain `u8`.
  pub fn bitor(self, rhs: u8) -> u8 { unimplemented!() }

  /// Use `u8::bitor_assign(&mut self, other: u8)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Use `u8::bitxor(self, other: u8)` to obtain `u8`.
  pub fn bitxor(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::bitxor_assign(&mut self, other: u8)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Use `u8::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `u8::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calculates self − rhs − borrow and returns a tuple containing the difference and the output borrow.
  pub fn borrowing_sub(self, rhs: u8, borrow: bool) -> (u8, bool) { unimplemented!() }

  /// Calculates self + rhs + carry and returns a tuple containing the sum and the output carry (in that order).
  pub fn carrying_add(self, rhs: u8, carry: bool) -> (u8, bool) { unimplemented!() }

  /// Calculates the “full carryless multiplication” without the possibility to overflow.
  pub fn carrying_carryless_mul(self, rhs: u8, carry: u8) -> (u8, u8) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry without the possibility to overflow.
  pub fn carrying_mul(self, rhs: u8, carry: u8) -> (u8, u8) { unimplemented!() }

  /// Calculates the “full multiplication” self * rhs + carry + add.
  pub fn carrying_mul_add(self, rhs: u8, carry: u8, add: u8) -> (u8, u8) { unimplemented!() }

  /// Performs a carry-less multiplication, returning the lower bits.
  pub fn carryless_mul(self, rhs: u8) -> u8 { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as a signed integer of the same size.
  pub fn cast_signed(self) -> i8 { unimplemented!() }

  /// Checked integer addition. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Checked addition with a signed integer. Computes self + rhs, returning None if overflow occurred.
  pub fn checked_add_signed(self, rhs: i8) -> Option<u8> { unimplemented!() }

  /// Converts self to the target integer type, returning None if the value is not representable by the target type.
  pub fn checked_cast(self) -> Option<T>where T: CheckedCastFromInt<u8>, { unimplemented!() }

  /// Use `u8::checked_cast_from(value: i8)` to obtain `Option<u8>`.
  pub fn checked_cast_from(value: i8) -> Option<u8> { unimplemented!() }

  /// Checked conversion of self to a signed integer of the same size, returning None if self is larger than the signed integer’s maximum value.
  pub fn checked_cast_signed(self) -> Option<i8> { unimplemented!() }

  /// Checked integer division. Computes self / rhs, returning None if rhs == 0.
  pub fn checked_div(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Checked Euclidean division. Computes self.div_euclid(rhs), returning None if rhs == 0.
  pub fn checked_div_euclid(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Checked integer division without remainder. Computes self / rhs, returning None if rhs == 0 or if self % rhs != 0.
  pub fn checked_div_exact(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn checked_ilog(self, base: u8) -> Option<u32> { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn checked_ilog10(self) -> Option<u32> { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn checked_ilog2(self) -> Option<u32> { unimplemented!() }

  /// Checked integer multiplication. Computes self * rhs, returning None if overflow occurred.
  pub fn checked_mul(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Checked negation. Computes -self, returning None unless self == 0.
  pub fn checked_neg(self) -> Option<u8> { unimplemented!() }

  /// Calculates the smallest value greater than or equal to self that is a multiple of rhs. Returns None if rhs is zero or the operation would result in overflow.
  pub fn checked_next_multiple_of(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self. If the next power of two is greater than the type’s maximum value, None is returned, otherwise the power of two is wrapped in Some.
  pub fn checked_next_power_of_two(self) -> Option<u8> { unimplemented!() }

  /// Checked exponentiation. Computes self.pow(exp), returning None if overflow occurred.
  pub fn checked_pow(self, exp: u32) -> Option<u8> { unimplemented!() }

  /// Checked integer remainder. Computes self % rhs, returning None if rhs == 0.
  pub fn checked_rem(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Checked Euclidean modulo. Computes self.rem_euclid(rhs), returning None if rhs == 0.
  pub fn checked_rem_euclid(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Checked shift left. Computes self << rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shl(self, rhs: u32) -> Option<u8> { unimplemented!() }

  /// Checked shift right. Computes self >> rhs, returning None if rhs is larger than or equal to the number of bits in self.
  pub fn checked_shr(self, rhs: u32) -> Option<u8> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs and checks if the result fits into an i8, returning None if overflow occurred.
  pub fn checked_signed_diff(self, rhs: u8) -> Option<i8> { unimplemented!() }

  /// Checked integer subtraction. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Checked subtraction with a signed integer. Computes self - rhs, returning None if overflow occurred.
  pub fn checked_sub_signed(self, rhs: i8) -> Option<u8> { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, returning None if the value is outside the bounds of the smaller type.
  pub fn checked_truncate(self) -> Option<Target>where u8: TruncateTarget<Target>, { unimplemented!() }

  /// Use `u8::clamp(self, min: u8, max: u8)` to obtain `u8`.
  pub fn clamp(self, min: u8, max: u8) -> u8 { unimplemented!() }

  /// Use `u8::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `u8::clone(&self)` to obtain `u8`.
  pub fn clone(&self) -> u8 { unimplemented!() }

  /// Use `u8::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `u8::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `u8::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `u8::cmp(&self, other: &u8)` to obtain `Ordering`.
  pub fn cmp(&self, other: &u8) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Returns the default value of 0
  pub fn default() -> u8 { unimplemented!() }

  /// Returns an integer with the least significant bits of self distributed to the bit locations specified by mask.
  pub fn deposit_bits(self, mask: u8) -> u8 { unimplemented!() }

  /// Use `u8::disjoint_bitor(self, other: u8)` to obtain `u8`.
  pub fn disjoint_bitor(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::div(self, other: u8)` to obtain `u8`.
  pub fn div(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::div_assign(&mut self, other: u8)` to obtain `()`.
  pub fn div_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards positive infinity.
  pub fn div_ceil(self, rhs: u8) -> u8 { unimplemented!() }

  /// Performs Euclidean division.
  pub fn div_euclid(self, rhs: u8) -> u8 { unimplemented!() }

  /// Integer division without remainder. Computes self / rhs, returning None if self % rhs != 0.
  pub fn div_exact(self, rhs: u8) -> Option<u8> { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards negative infinity.
  pub fn div_floor(self, rhs: u8) -> u8 { unimplemented!() }

  /// Use `u8::eq(&self, other: &u8)` to obtain `bool`.
  pub fn eq(&self, other: &u8) -> bool { unimplemented!() }

  /// Checks that two values are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: &u8) -> bool { unimplemented!() }

  /// Returns an iterator that produces an escaped version of a u8, treating it as an ASCII character.
  pub fn escape_ascii(self) -> EscapeDefault ⓘ { unimplemented!() }

  /// Returns an integer with the bit locations specified by mask packed contiguously into the least significant bits of the result.
  pub fn extract_bits(self, mask: u8) -> u8 { unimplemented!() }

  /// Format unsigned integers in the radix.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Formats this integer as an unsigned decimal number, using the memory pointed to by buf as storage for the returned string slice.
  pub fn format_into(self, buf: &mut NumBuffer<u8>) -> &str { unimplemented!() }

  /// Use `u8::forward(start: u8, n: usize)` to obtain `u8`.
  pub fn forward(start: u8, n: usize) -> u8 { unimplemented!() }

  /// Use `u8::forward_checked(start: u8, n: usize)` to obtain `Option<u8>`.
  pub fn forward_checked(start: u8, n: usize) -> Option<u8> { unimplemented!() }

  /// Use `u8::forward_overflowing(start: u8, n: usize)` to obtain `(u8, bool)`.
  pub fn forward_overflowing(start: u8, n: usize) -> (u8, bool) { unimplemented!() }

  /// Use `u8::forward_unchecked(start: u8, n: usize)` to obtain `u8`.
  pub fn forward_unchecked(start: u8, n: usize) -> u8 { unimplemented!() }

  /// Use `u8::from(chr: AsciiChar)` to obtain `u8`.
  pub fn from(chr: AsciiChar) -> u8 { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with decimal digits.
  pub fn from_ascii_bytes(src: T) -> Result<u8, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Parses an integer from an ASCII-byte slice with digits in a given base.
  pub fn from_ascii_bytes_radix( src: T, radix: u32, ) -> Result<u8, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: u8) -> u8 { unimplemented!() }

  /// Creates a native endian integer value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: [u8; 1]) -> u8 { unimplemented!() }

  /// Use `u8::from_iter(iter: I)` to obtain `ByteStringwhere I: IntoIterator<Item = u8>,`.
  pub fn from_iter(iter: I) -> ByteStringwhere I: IntoIterator<Item = u8>, { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: u8) -> u8 { unimplemented!() }

  /// Creates a native endian integer value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: [u8; 1]) -> u8 { unimplemented!() }

  /// Creates a native endian integer value from its memory representation as a byte array in native endianness.
  pub fn from_ne_bytes(bytes: [u8; 1]) -> u8 { unimplemented!() }

  /// Parses an integer from a string slice with decimal digits.
  pub fn from_str(src: &str) -> Result<u8, ParseIntError> { unimplemented!() }

  /// Parses an integer from a string slice with digits in a given base.
  pub fn from_str_radix(src: &str, radix: u32) -> Result<u8, ParseIntError> { unimplemented!() }

  /// Performs a left funnel shift.
  pub fn funnel_shl(self, right: u8, n: u32) -> u8 { unimplemented!() }

  /// Performs a right funnel shift.
  pub fn funnel_shr(self, right: u8, n: u32) -> u8 { unimplemented!() }

  /// Use `u8::ge(&self, other: &u8)` to obtain `bool`.
  pub fn ge(&self, other: &u8) -> bool { unimplemented!() }

  /// Use `u8::gt(&self, other: &u8)` to obtain `bool`.
  pub fn gt(&self, other: &u8) -> bool { unimplemented!() }

  /// Use `u8::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `u8::hash_slice(data: &[u8], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[u8], state: &mut H) -> () { unimplemented!() }

  /// Returns the index of the highest bit set to one in self, or None if self is 0.
  pub fn highest_one(self) -> Option<u32> { unimplemented!() }

  /// Returns the logarithm of the number with respect to an arbitrary base, rounded down.
  pub fn ilog(self, base: u8) -> u32 { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn ilog10(self) -> u32 { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn ilog2(self) -> u32 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Checks if the value is within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII alphabetic character:
  pub fn is_ascii_alphabetic(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII alphanumeric character:
  pub fn is_ascii_alphanumeric(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII control character: U+0000 NUL ..= U+001F UNIT SEPARATOR, or U+007F DELETE. Note that most ASCII whitespace characters are control characters, but SPACE is not.
  pub fn is_ascii_control(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII decimal digit: U+0030 ‘0’ ..= U+0039 ‘9’.
  pub fn is_ascii_digit(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII graphic character (i.e. not whitespace or control): U+0021 ‘!’ ..= U+007E ‘~’.
  pub fn is_ascii_graphic(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII hexadecimal digit:
  pub fn is_ascii_hexdigit(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII lowercase character: U+0061 ‘a’ ..= U+007A ‘z’.
  pub fn is_ascii_lowercase(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII octal digit: U+0030 ‘0’ ..= U+0037 ‘7’.
  pub fn is_ascii_octdigit(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII punctuation or symbol character (i.e. not alphanumeric, whitespace, or control):
  pub fn is_ascii_punctuation(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII uppercase character: U+0041 ‘A’ ..= U+005A ‘Z’.
  pub fn is_ascii_uppercase(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII whitespace character: U+0020 SPACE, U+0009 HORIZONTAL TAB, U+000A LINE FEED, U+000C FORM FEED, or U+000D CARRIAGE RETURN.
  pub fn is_ascii_whitespace(&self) -> bool { unimplemented!() }

  /// Returns true if self is an integer multiple of rhs, and false otherwise.
  pub fn is_multiple_of(self, rhs: u8) -> bool { unimplemented!() }

  /// Returns true if and only if self == 2^k for some unsigned integer k.
  pub fn is_power_of_two(self) -> bool { unimplemented!() }

  /// Returns self with only the most significant bit set, or 0 if the input is 0.
  pub fn isolate_highest_one(self) -> u8 { unimplemented!() }

  /// Returns self with only the least significant bit set, or 0 if the input is 0.
  pub fn isolate_lowest_one(self) -> u8 { unimplemented!() }

  /// Returns the square root of the number, rounded down.
  pub fn isqrt(self) -> u8 { unimplemented!() }

  /// Use `u8::le(&self, other: &u8)` to obtain `bool`.
  pub fn le(&self, other: &u8) -> bool { unimplemented!() }

  /// Returns the number of leading ones in the binary representation of self.
  pub fn leading_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Returns the index of the lowest bit set to one in self, or None if self is 0.
  pub fn lowest_one(self) -> Option<u32> { unimplemented!() }

  /// Use `u8::lt(&self, other: &u8)` to obtain `bool`.
  pub fn lt(&self, other: &u8) -> bool { unimplemented!() }

  /// Converts this value to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this value to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Use `u8::max(self, other: u8)` to obtain `u8`.
  pub fn max(self, other: u8) -> u8 { unimplemented!() }

  /// New code should prefer to use u8::MAX instead.
  pub fn max_value() -> u8 { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, rhs: u8) -> u8 { unimplemented!() }

  /// Use `u8::min(self, other: u8)` to obtain `u8`.
  pub fn min(self, other: u8) -> u8 { unimplemented!() }

  /// New code should prefer to use u8::MIN instead.
  pub fn min_value() -> u8 { unimplemented!() }

  /// Use `u8::mul(self, other: u8)` to obtain `u8`.
  pub fn mul(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::mul_assign(&mut self, other: u8)` to obtain `()`.
  pub fn mul_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Use `u8::ne(&self, other: &u8)` to obtain `bool`.
  pub fn ne(&self, other: &u8) -> bool { unimplemented!() }

  /// Calculates the smallest value greater than or equal to self that is a multiple of rhs.
  pub fn next_multiple_of(self, rhs: u8) -> u8 { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self.
  pub fn next_power_of_two(self) -> u8 { unimplemented!() }

  /// Use `u8::not(self)` to obtain `u8`.
  pub fn not(self) -> u8 { unimplemented!() }

  /// Calculates self + rhs.
  pub fn overflowing_add(self, rhs: u8) -> (u8, bool) { unimplemented!() }

  /// Calculates self + rhs with a signed rhs.
  pub fn overflowing_add_signed(self, rhs: i8) -> (u8, bool) { unimplemented!() }

  /// Calculates the divisor when self is divided by rhs.
  pub fn overflowing_div(self, rhs: u8) -> (u8, bool) { unimplemented!() }

  /// Calculates the quotient of Euclidean division self.div_euclid(rhs).
  pub fn overflowing_div_euclid(self, rhs: u8) -> (u8, bool) { unimplemented!() }

  /// Calculates the multiplication of self and rhs.
  pub fn overflowing_mul(self, rhs: u8) -> (u8, bool) { unimplemented!() }

  /// Negates self in an overflowing fashion.
  pub fn overflowing_neg(self) -> (u8, bool) { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn overflowing_pow(self, exp: u32) -> (u8, bool) { unimplemented!() }

  /// Calculates the remainder when self is divided by rhs.
  pub fn overflowing_rem(self, rhs: u8) -> (u8, bool) { unimplemented!() }

  /// Calculates the remainder self.rem_euclid(rhs) as if by Euclidean division.
  pub fn overflowing_rem_euclid(self, rhs: u8) -> (u8, bool) { unimplemented!() }

  /// Shifts self left by rhs bits.
  pub fn overflowing_shl(self, rhs: u32) -> (u8, bool) { unimplemented!() }

  /// Shifts self right by rhs bits.
  pub fn overflowing_shr(self, rhs: u32) -> (u8, bool) { unimplemented!() }

  /// Calculates self - rhs.
  pub fn overflowing_sub(self, rhs: u8) -> (u8, bool) { unimplemented!() }

  /// Calculates self - rhs with a signed rhs
  pub fn overflowing_sub_signed(self, rhs: i8) -> (u8, bool) { unimplemented!() }

  /// Use `u8::partial_cmp(&self, other: &u8)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &u8) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> u8 { unimplemented!() }

  /// Use `u8::product(iter: I)` to obtain `u8where I: Iterator<Item = u8>,`.
  pub fn product(iter: I) -> u8where I: Iterator<Item = u8>, { unimplemented!() }

  /// Use `u8::rem(self, other: u8)` to obtain `u8`.
  pub fn rem(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::rem_assign(&mut self, other: u8)` to obtain `()`.
  pub fn rem_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Calculates the least remainder of self when divided by rhs.
  pub fn rem_euclid(self, rhs: u8) -> u8 { unimplemented!() }

  /// Reverses the order of bits in the integer. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> u8 { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> u8 { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> u8 { unimplemented!() }

  /// Use `u8::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `u8`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> u8 { unimplemented!() }

  /// Saturating integer addition. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add(self, rhs: u8) -> u8 { unimplemented!() }

  /// Saturating addition with a signed integer. Computes self + rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_add_signed(self, rhs: i8) -> u8 { unimplemented!() }

  /// Converts self to the target integer type, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_cast(self) -> Twhere T: BoundedCastFromInt<u8>, { unimplemented!() }

  /// Use `u8::saturating_cast_from(value: i8)` to obtain `u8`.
  pub fn saturating_cast_from(value: i8) -> u8 { unimplemented!() }

  /// Saturating conversion of self to a signed integer of the same size.
  pub fn saturating_cast_signed(self) -> i8 { unimplemented!() }

  /// Saturating integer division. Computes self / rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_div(self, rhs: u8) -> u8 { unimplemented!() }

  /// Saturating integer multiplication. Computes self * rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_mul(self, rhs: u8) -> u8 { unimplemented!() }

  /// Saturating integer exponentiation. Computes self.pow(exp), saturating at the numeric bounds instead of overflowing.
  pub fn saturating_pow(self, exp: u32) -> u8 { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub(self, rhs: u8) -> u8 { unimplemented!() }

  /// Saturating integer subtraction. Computes self - rhs, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_sub_signed(self, rhs: i8) -> u8 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, saturating at numeric bounds instead of truncating.
  pub fn saturating_truncate(self) -> Targetwhere u8: TruncateTarget<Target>, { unimplemented!() }

  /// Use `u8::shl(self, other: u8)` to obtain `u8`.
  pub fn shl(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::shl_assign(&mut self, other: u8)` to obtain `()`.
  pub fn shl_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Exact shift left. Computes self << rhs as long as it can be reversed losslessly.
  pub fn shl_exact(self, rhs: u32) -> Option<u8> { unimplemented!() }

  /// Use `u8::shr(self, other: u8)` to obtain `u8`.
  pub fn shr(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::shr_assign(&mut self, other: u8)` to obtain `()`.
  pub fn shr_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Exact shift right. Computes self >> rhs as long as it can be reversed losslessly.
  pub fn shr_exact(self, rhs: u32) -> Option<u8> { unimplemented!() }

  /// Use `u8::steps_between(start: &u8, end: &u8)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(start: &u8, end: &u8) -> (usize, Option<usize>) { unimplemented!() }

  /// Strict integer addition. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add(self, rhs: u8) -> u8 { unimplemented!() }

  /// Strict addition with a signed integer. Computes self + rhs, panicking if overflow occurred.
  pub fn strict_add_signed(self, rhs: i8) -> u8 { unimplemented!() }

  /// Converts self to the target integer type, panicking if the value is not representable by the target type.
  pub fn strict_cast(self) -> Twhere T: CheckedCastFromInt<u8>, { unimplemented!() }

  /// Use `u8::strict_cast_from(value: i8)` to obtain `u8`.
  pub fn strict_cast_from(value: i8) -> u8 { unimplemented!() }

  /// Strict conversion of self to a signed integer of the same size, which panics if self is larger than the signed integer’s maximum value.
  pub fn strict_cast_signed(self) -> i8 { unimplemented!() }

  /// Strict integer division. Computes self / rhs.
  pub fn strict_div(self, rhs: u8) -> u8 { unimplemented!() }

  /// Strict Euclidean division. Computes self.div_euclid(rhs).
  pub fn strict_div_euclid(self, rhs: u8) -> u8 { unimplemented!() }

  /// Strict integer multiplication. Computes self * rhs, panicking if overflow occurred.
  pub fn strict_mul(self, rhs: u8) -> u8 { unimplemented!() }

  /// Strict negation. Computes -self, panicking unless self == 0.
  pub fn strict_neg(self) -> u8 { unimplemented!() }

  /// Strict exponentiation. Computes self.pow(exp), panicking if overflow occurred.
  pub fn strict_pow(self, exp: u32) -> u8 { unimplemented!() }

  /// Strict integer remainder. Computes self % rhs.
  pub fn strict_rem(self, rhs: u8) -> u8 { unimplemented!() }

  /// Strict Euclidean modulo. Computes self.rem_euclid(rhs).
  pub fn strict_rem_euclid(self, rhs: u8) -> u8 { unimplemented!() }

  /// Strict shift left. Computes self << rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shl(self, rhs: u32) -> u8 { unimplemented!() }

  /// Strict shift right. Computes self >> rhs, panicking if rhs is larger than or equal to the number of bits in self.
  pub fn strict_shr(self, rhs: u32) -> u8 { unimplemented!() }

  /// Strict integer subtraction. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub(self, rhs: u8) -> u8 { unimplemented!() }

  /// Strict subtraction with a signed integer. Computes self - rhs, panicking if overflow occurred.
  pub fn strict_sub_signed(self, rhs: i8) -> u8 { unimplemented!() }

  /// Use `u8::sub(self, other: u8)` to obtain `u8`.
  pub fn sub(self, other: u8) -> u8 { unimplemented!() }

  /// Use `u8::sub_assign(&mut self, other: u8)` to obtain `()`.
  pub fn sub_assign(&mut self, other: u8) -> () { unimplemented!() }

  /// Use `u8::sum(iter: I)` to obtain `u8where I: Iterator<Item = u8>,`.
  pub fn sum(iter: I) -> u8where I: Iterator<Item = u8>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> u8 { unimplemented!() }

  /// Makes a copy of the value in its ASCII lower case equivalent.
  pub fn to_ascii_lowercase(&self) -> u8 { unimplemented!() }

  /// Makes a copy of the value in its ASCII upper case equivalent.
  pub fn to_ascii_uppercase(&self) -> u8 { unimplemented!() }

  /// Converts self to big endian from the target’s endianness.
  pub fn to_be(self) -> u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> [u8 { unimplemented!() }

  /// Converts self to little endian from the target’s endianness.
  pub fn to_le(self) -> u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> [u8 { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> [u8 { unimplemented!() }

  /// Use `u8::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `u8::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing ones in the binary representation of self.
  pub fn trailing_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Truncate an integer to an integer of the same size or smaller, preserving the least significant bits.
  pub fn truncate(self) -> Targetwhere u8: TruncateTarget<Target>, { unimplemented!() }

  /// Tries to convert a char into a u8.
  pub fn try_from(c: char) -> Result<u8, <u8 as TryFrom<char>>::Error> { unimplemented!() }

  /// Use `u8::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `u8::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Unbounded shift left. Computes self << rhs, without bounding the value of rhs.
  pub fn unbounded_shl(self, rhs: u32) -> u8 { unimplemented!() }

  /// Unbounded shift right. Computes self >> rhs, without bounding the value of rhs.
  pub fn unbounded_shr(self, rhs: u32) -> u8 { unimplemented!() }

  /// Unchecked integer addition. Computes self + rhs, assuming overflow cannot occur.
  pub fn unchecked_add(self, rhs: u8) -> u8 { unimplemented!() }

  /// Converts self to the target integer type, assuming the value is representable by the target type.
  pub fn unchecked_cast(self) -> Twhere T: CheckedCastFromInt<u8>, { unimplemented!() }

  /// Use `u8::unchecked_cast_from(value: i8)` to obtain `u8`.
  pub fn unchecked_cast_from(value: i8) -> u8 { unimplemented!() }

  /// Same value as self | other, but UB if any bit position is set in both inputs.
  pub fn unchecked_disjoint_bitor(self, other: u8) -> u8 { unimplemented!() }

  /// Unchecked integer division without remainder. Computes self / rhs.
  pub fn unchecked_div_exact(self, rhs: u8) -> u8 { unimplemented!() }

  /// Unchecked funnel shift left.
  pub fn unchecked_funnel_shl(self, right: u8, n: u32) -> u8 { unimplemented!() }

  /// Unchecked funnel shift right.
  pub fn unchecked_funnel_shr(self, right: u8, n: u32) -> u8 { unimplemented!() }

  /// Unchecked integer multiplication. Computes self * rhs, assuming overflow cannot occur.
  pub fn unchecked_mul(self, rhs: u8) -> u8 { unimplemented!() }

  /// Unchecked shift left. Computes self << rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shl(self, rhs: u32) -> u8 { unimplemented!() }

  /// Unchecked exact shift left. Computes self << rhs, assuming the operation can be losslessly reversed rhs cannot be larger than u8::BITS.
  pub fn unchecked_shl_exact(self, rhs: u32) -> u8 { unimplemented!() }

  /// Unchecked shift right. Computes self >> rhs, assuming that rhs is less than the number of bits in self.
  pub fn unchecked_shr(self, rhs: u32) -> u8 { unimplemented!() }

  /// Unchecked exact shift right. Computes self >> rhs, assuming the operation can be losslessly reversed and rhs cannot be larger than u8::BITS.
  pub fn unchecked_shr_exact(self, rhs: u32) -> u8 { unimplemented!() }

  /// Unchecked integer subtraction. Computes self - rhs, assuming overflow cannot occur.
  pub fn unchecked_sub(self, rhs: u8) -> u8 { unimplemented!() }

  /// Widen to an integer of the same size or larger, preserving its value.
  pub fn widen(self) -> Targetwhere u8: WidenTarget<Target>, { unimplemented!() }

  /// Performs a widening carry-less multiplication.
  pub fn widening_carryless_mul(self, rhs: u8) -> u16 { unimplemented!() }

  /// Widening multiplication. Computes self * rhs, widening to a larger integer.
  pub fn widening_mul(self, rhs: u8) -> u16 { unimplemented!() }

  /// Wrapping (modular) addition. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add(self, rhs: u8) -> u8 { unimplemented!() }

  /// Wrapping (modular) addition with a signed integer. Computes self + rhs, wrapping around at the boundary of the type.
  pub fn wrapping_add_signed(self, rhs: i8) -> u8 { unimplemented!() }

  /// Converts self to the target integer type, wrapping around at the boundary of the target type.
  pub fn wrapping_cast(self) -> Twhere T: BoundedCastFromInt<u8>, { unimplemented!() }

  /// Use `u8::wrapping_cast_from(value: i8)` to obtain `u8`.
  pub fn wrapping_cast_from(value: i8) -> u8 { unimplemented!() }

  /// Wrapping (modular) division. Computes self / rhs.
  pub fn wrapping_div(self, rhs: u8) -> u8 { unimplemented!() }

  /// Wrapping Euclidean division. Computes self.div_euclid(rhs).
  pub fn wrapping_div_euclid(self, rhs: u8) -> u8 { unimplemented!() }

  /// Wrapping (modular) multiplication. Computes self * rhs, wrapping around at the boundary of the type.
  pub fn wrapping_mul(self, rhs: u8) -> u8 { unimplemented!() }

  /// Wrapping (modular) negation. Computes -self, wrapping around at the boundary of the type.
  pub fn wrapping_neg(self) -> u8 { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to n. If the next power of two is greater than the type’s maximum value, the return value is wrapped to 0.
  pub fn wrapping_next_power_of_two(self) -> u8 { unimplemented!() }

  /// Wrapping (modular) exponentiation. Computes self.pow(exp), wrapping around at the boundary of the type.
  pub fn wrapping_pow(self, exp: u32) -> u8 { unimplemented!() }

  /// Wrapping (modular) remainder. Computes self % rhs.
  pub fn wrapping_rem(self, rhs: u8) -> u8 { unimplemented!() }

  /// Wrapping Euclidean modulo. Computes self.rem_euclid(rhs).
  pub fn wrapping_rem_euclid(self, rhs: u8) -> u8 { unimplemented!() }

  /// Panic-free bitwise shift-left; yields self << mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shl(self, rhs: u32) -> u8 { unimplemented!() }

  /// Panic-free bitwise shift-right; yields self >> mask(rhs), where mask removes any high-order bits of rhs that would cause the shift to exceed the bitwidth of the type.
  pub fn wrapping_shr(self, rhs: u32) -> u8 { unimplemented!() }

  /// Wrapping (modular) subtraction. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub(self, rhs: u8) -> u8 { unimplemented!() }

  /// Wrapping (modular) subtraction with a signed integer. Computes self - rhs, wrapping around at the boundary of the type.
  pub fn wrapping_sub_signed(self, rhs: i8) -> u8 { unimplemented!() }

}
