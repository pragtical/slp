use std::num::NonZero;

/// A value that is known not to equal zero.
impl NonZero {

  /// Computes the absolute value of self. See i8::abs for documentation on overflow behavior.
  pub fn abs(self) -> NonZero<i8> { unimplemented!() }

  /// Use `std::num::NonZero::backward(start: NonZero<u8>, n: usize)` to obtain `NonZero<u8>`.
  pub fn backward(start: NonZero<u8>, n: usize) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::backward_checked(start: NonZero<u8>, n: usize)` to obtain `Option<NonZero<u8>>`.
  pub fn backward_checked(start: NonZero<u8>, n: usize) -> Option<NonZero<u8>> { unimplemented!() }

  /// Use `std::num::NonZero::backward_overflowing(start: NonZero<u8>, n: usize)` to obtain `(NonZero<u8>, bool)`.
  pub fn backward_overflowing(start: NonZero<u8>, n: usize) -> (NonZero<u8>, bool) { unimplemented!() }

  /// Use `std::num::NonZero::backward_unchecked(start: NonZero<u8>, n: usize)` to obtain `NonZero<u8>`.
  pub fn backward_unchecked(start: NonZero<u8>, n: usize) -> NonZero<u8> { unimplemented!() }

  /// Returns the minimum number of bits required to represent self.
  pub fn bit_width(self) -> NonZero<u32> { unimplemented!() }

  /// Use `std::num::NonZero::bitor(self, rhs: NonZero<T>)` to obtain `<NonZero<T> as BitOr>::Output`.
  pub fn bitor(self, rhs: NonZero<T>) -> <NonZero<T> as BitOr>::Output { unimplemented!() }

  /// Use `std::num::NonZero::bitor_assign(&mut self, rhs: NonZero<T>)` to obtain `()`.
  pub fn bitor_assign(&mut self, rhs: NonZero<T>) -> () { unimplemented!() }

  /// Use `std::num::NonZero::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::num::NonZero::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as a signed integer of the same size.
  pub fn cast_signed(self) -> NonZero<i8> { unimplemented!() }

  /// Returns the bit pattern of self reinterpreted as an unsigned integer of the same size.
  pub fn cast_unsigned(self) -> NonZero<u8> { unimplemented!() }

  /// Checked absolute value. Checks for overflow and returns None if self == NonZero::<i8>::MIN. The result cannot be zero.
  pub fn checked_abs(self) -> Option<NonZero<i8>> { unimplemented!() }

  /// Adds an unsigned integer to a non-zero value. Checks for overflow and returns None on overflow. As a consequence, the result cannot wrap to zero.
  pub fn checked_add(self, other: u8) -> Option<NonZero<u8>> { unimplemented!() }

  /// Multiplies two non-zero integers together. Checks for overflow and returns None on overflow. As a consequence, the result cannot wrap to zero.
  pub fn checked_mul(self, other: NonZero<u8>) -> Option<NonZero<u8>> { unimplemented!() }

  /// Checked negation. Computes -self, returning None if self == NonZero::<i8>::MIN.
  pub fn checked_neg(self) -> Option<NonZero<i8>> { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self. Checks for overflow and returns None if the next power of two is greater than the type’s maximum value. As a consequence, the result cannot wrap to zero.
  pub fn checked_next_power_of_two(self) -> Option<NonZero<u8>> { unimplemented!() }

  /// Raises non-zero value to an integer power. Checks for overflow and returns None on overflow. As a consequence, the result cannot wrap to zero.
  pub fn checked_pow(self, other: u32) -> Option<NonZero<u8>> { unimplemented!() }

  /// Use `std::num::NonZero::clamp(self, min: NonZero<T>, max: NonZero<T>)` to obtain `NonZero<T>`.
  pub fn clamp(self, min: NonZero<T>, max: NonZero<T>) -> NonZero<T> { unimplemented!() }

  /// Use `std::num::NonZero::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::num::NonZero::clone(&self)` to obtain `NonZero<T>`.
  pub fn clone(&self) -> NonZero<T> { unimplemented!() }

  /// Use `std::num::NonZero::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::num::NonZero::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::num::NonZero::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::num::NonZero::cmp(&self, other: &NonZero<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &NonZero<T>) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> NonZero<u32> { unimplemented!() }

  /// Same as self / other.get(), but because other is a NonZero<_>, there’s never a runtime check for division-by-zero.
  pub fn div(self, other: NonZero<u8>) -> u8 { unimplemented!() }

  /// Same as self /= other.get(), but because other is a NonZero<_>, there’s never a runtime check for division-by-zero.
  pub fn div_assign(&mut self, other: NonZero<u8>) -> () { unimplemented!() }

  /// Calculates the quotient of self and rhs, rounding the result towards positive infinity.
  pub fn div_ceil(self, rhs: NonZero<u8>) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::eq(&self, other: &NonZero<T>)` to obtain `bool`.
  pub fn eq(&self, other: &NonZero<T>) -> bool { unimplemented!() }

  /// Use `std::num::NonZero::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::num::NonZero::forward(start: NonZero<u8>, n: usize)` to obtain `NonZero<u8>`.
  pub fn forward(start: NonZero<u8>, n: usize) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::forward_checked(start: NonZero<u8>, n: usize)` to obtain `Option<NonZero<u8>>`.
  pub fn forward_checked(start: NonZero<u8>, n: usize) -> Option<NonZero<u8>> { unimplemented!() }

  /// Use `std::num::NonZero::forward_overflowing(start: NonZero<u8>, n: usize)` to obtain `(NonZero<u8>, bool)`.
  pub fn forward_overflowing(start: NonZero<u8>, n: usize) -> (NonZero<u8>, bool) { unimplemented!() }

  /// Use `std::num::NonZero::forward_unchecked(start: NonZero<u8>, n: usize)` to obtain `NonZero<u8>`.
  pub fn forward_unchecked(start: NonZero<u8>, n: usize) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::from(align: Alignment)` to obtain `NonZero<usize>`.
  pub fn from(align: Alignment) -> NonZero<usize> { unimplemented!() }

  /// Parses a non-zero integer from an ASCII-byte slice with decimal digits.
  pub fn from_ascii_bytes(src: T) -> Result<NonZero<u8>, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Parses a non-zero integer from an ASCII-byte slice with digits in a given base.
  pub fn from_ascii_bytes_radix( src: T, radix: u32, ) -> Result<NonZero<u8>, ParseIntError>where T: AsRef<[u8]>, { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: NonZero<u8>) -> NonZero<u8> { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: NonZero<u8>) -> NonZero<u8> { unimplemented!() }

  /// Converts a reference to a non-zero mutable reference if the referenced value is not zero.
  pub fn from_mut(n: &mut T) -> Option<&mut NonZero<T>> { unimplemented!() }

  /// Converts a mutable reference to a non-zero mutable reference without checking whether the referenced value is non-zero. This results in undefined behavior if the referenced value is zero.
  pub fn from_mut_unchecked(n: &mut T) -> &mut NonZero<T> { unimplemented!() }

  /// Parses a non-zero integer from a string slice with decimal digits.
  pub fn from_str(src: &str) -> Result<NonZero<u8>, <NonZero<u8> as FromStr>::Err> { unimplemented!() }

  /// Parses a non-zero integer from a string slice with digits in a given base.
  pub fn from_str_radix( src: &str, radix: u32, ) -> Result<NonZero<u8>, ParseIntError> { unimplemented!() }

  /// Use `std::num::NonZero::ge(&self, other: &NonZero<T>)` to obtain `bool`.
  pub fn ge(&self, other: &NonZero<T>) -> bool { unimplemented!() }

  /// Returns the contained value as a primitive type.
  pub fn get(self) -> T { unimplemented!() }

  /// Use `std::num::NonZero::gt(&self, other: &NonZero<T>)` to obtain `bool`.
  pub fn gt(&self, other: &NonZero<T>) -> bool { unimplemented!() }

  /// Use `std::num::NonZero::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::num::NonZero::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Returns the index of the highest bit set to one in self.
  pub fn highest_one(self) -> u32 { unimplemented!() }

  /// Returns the base 10 logarithm of the number, rounded down.
  pub fn ilog10(self) -> u32 { unimplemented!() }

  /// Returns the base 2 logarithm of the number, rounded down.
  pub fn ilog2(self) -> u32 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if self is negative and false if the number is positive.
  pub fn is_negative(self) -> bool { unimplemented!() }

  /// Returns true if self is positive and false if the number is negative.
  pub fn is_positive(self) -> bool { unimplemented!() }

  /// Returns true if and only if self == (1 << k) for some k.
  pub fn is_power_of_two(self) -> bool { unimplemented!() }

  /// Returns self with only the most significant bit set.
  pub fn isolate_highest_one(self) -> NonZero<u8> { unimplemented!() }

  /// Returns self with only the least significant bit set.
  pub fn isolate_lowest_one(self) -> NonZero<u8> { unimplemented!() }

  /// Returns the square root of the number, rounded down.
  pub fn isqrt(self) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::le(&self, other: &NonZero<T>)` to obtain `bool`.
  pub fn le(&self, other: &NonZero<T>) -> bool { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Returns the index of the lowest bit set to one in self.
  pub fn lowest_one(self) -> u32 { unimplemented!() }

  /// Use `std::num::NonZero::lt(&self, other: &NonZero<T>)` to obtain `bool`.
  pub fn lt(&self, other: &NonZero<T>) -> bool { unimplemented!() }

  /// Use `std::num::NonZero::max(self, other: NonZero<T>)` to obtain `NonZero<T>`.
  pub fn max(self, other: NonZero<T>) -> NonZero<T> { unimplemented!() }

  /// Calculates the midpoint (average) between self and rhs.
  pub fn midpoint(self, rhs: NonZero<u8>) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::min(self, other: NonZero<T>)` to obtain `NonZero<T>`.
  pub fn min(self, other: NonZero<T>) -> NonZero<T> { unimplemented!() }

  /// Use `std::num::NonZero::ne(&self, other: &NonZero<T>)` to obtain `bool`.
  pub fn ne(&self, other: &NonZero<T>) -> bool { unimplemented!() }

  /// Use `std::num::NonZero::neg(self)` to obtain `NonZero<i8>`.
  pub fn neg(self) -> NonZero<i8> { unimplemented!() }

  /// Creates a non-zero if the given value is not zero.
  pub fn new(n: T) -> Option<NonZero<T>> { unimplemented!() }

  /// Creates a non-zero without checking whether the value is non-zero. This results in undefined behavior if the value is zero.
  pub fn new_unchecked(n: T) -> NonZero<T> { unimplemented!() }

  /// Computes the absolute value of self, with overflow information, see i8::overflowing_abs.
  pub fn overflowing_abs(self) -> (NonZero<i8>, bool) { unimplemented!() }

  /// Negates self, overflowing if this is equal to the minimum value.
  pub fn overflowing_neg(self) -> (NonZero<i8>, bool) { unimplemented!() }

  /// Use `std::num::NonZero::partial_cmp(&self, other: &NonZero<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &NonZero<T>) -> Option<Ordering> { unimplemented!() }

  /// This operation satisfies n % d == n - (n / d) * d, and cannot panic.
  pub fn rem(self, other: NonZero<u8>) -> u8 { unimplemented!() }

  /// This operation satisfies n % d == n - (n / d) * d, and cannot panic.
  pub fn rem_assign(&mut self, other: NonZero<u8>) -> () { unimplemented!() }

  /// Reverses the order of bits in the integer. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> NonZero<u8> { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> NonZero<u8> { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> NonZero<u8> { unimplemented!() }

  /// Saturating absolute value, see i8::saturating_abs.
  pub fn saturating_abs(self) -> NonZero<i8> { unimplemented!() }

  /// Adds an unsigned integer to a non-zero value. Return NonZero::<u8>::MAX on overflow.
  pub fn saturating_add(self, other: u8) -> NonZero<u8> { unimplemented!() }

  /// Multiplies two non-zero integers together. Return NonZero::<u8>::MAX on overflow.
  pub fn saturating_mul(self, other: NonZero<u8>) -> NonZero<u8> { unimplemented!() }

  /// Saturating negation. Computes -self, returning NonZero::<i8>::MAX if self == NonZero::<i8>::MIN instead of overflowing.
  pub fn saturating_neg(self) -> NonZero<i8> { unimplemented!() }

  /// Raise non-zero value to an integer power. Return NonZero::<u8>::MAX on overflow.
  pub fn saturating_pow(self, other: u32) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::steps_between( start: &NonZero<u8>, end: &NonZero<u8>, )` to obtain `(usize, Option<usize>)`.
  pub fn steps_between( start: &NonZero<u8>, end: &NonZero<u8>, ) -> (usize, Option<usize>) { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> NonZero<u8> { unimplemented!() }

  /// Converts self to big endian from the target’s endianness.
  pub fn to_be(self) -> NonZero<u8> { unimplemented!() }

  /// Converts self to little endian from the target’s endianness.
  pub fn to_le(self) -> NonZero<u8> { unimplemented!() }

  /// Use `std::num::NonZero::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::num::NonZero::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Attempts to convert NonZero<i8> to NonZero<u8>.
  pub fn try_from( value: NonZero<i8>, ) -> Result<NonZero<u8>, <NonZero<u8> as TryFrom<NonZero<i8>>>::Error> { unimplemented!() }

  /// Use `std::num::NonZero::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::num::NonZero::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Adds an unsigned integer to a non-zero value, assuming overflow cannot occur. Overflow is unchecked, and it is undefined behavior to overflow even if the result would wrap to a non-zero value.
  pub fn unchecked_add(self, other: u8) -> NonZero<u8> { unimplemented!() }

  /// Multiplies two non-zero integers together, assuming overflow cannot occur. Overflow is unchecked, and it is undefined behavior to overflow even if the result would wrap to a non-zero value.
  pub fn unchecked_mul(self, other: NonZero<u8>) -> NonZero<u8> { unimplemented!() }

  /// Computes the absolute value of self without any wrapping or panicking.
  pub fn unsigned_abs(self) -> NonZero<u8> { unimplemented!() }

  /// Wrapping absolute value, see i8::wrapping_abs.
  pub fn wrapping_abs(self) -> NonZero<i8> { unimplemented!() }

  /// Wrapping (modular) negation. Computes -self, wrapping around at the boundary of the type.
  pub fn wrapping_neg(self) -> NonZero<i8> { unimplemented!() }

}
