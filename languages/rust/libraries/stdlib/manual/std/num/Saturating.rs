use std::num::Saturating;

/// Provides intentionally-saturating arithmetic on T.
impl Saturating {

  /// Saturating absolute value. Computes self.abs(), returning MAX if self == MIN instead of overflowing.
  pub fn abs(self) -> Saturating<isize> { unimplemented!() }

  /// Use `std::num::Saturating::add(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn add(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::add_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn add_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Use `std::num::Saturating::bitand(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn bitand(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::bitand_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Use `std::num::Saturating::bitor(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn bitor(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::bitor_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Use `std::num::Saturating::bitxor(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn bitxor(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::bitxor_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Use `std::num::Saturating::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::num::Saturating::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::num::Saturating::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::num::Saturating::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::num::Saturating::clone(&self)` to obtain `Saturating<T>`.
  pub fn clone(&self) -> Saturating<T> { unimplemented!() }

  /// Use `std::num::Saturating::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::num::Saturating::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::num::Saturating::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::num::Saturating::cmp(&self, other: &Saturating<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Saturating<T>) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Use `std::num::Saturating::default()` to obtain `Saturating<T>`.
  pub fn default() -> Saturating<T> { unimplemented!() }

  /// Use `std::num::Saturating::div(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn div(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::div_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn div_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Use `std::num::Saturating::eq(&self, other: &Saturating<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Saturating<T>) -> bool { unimplemented!() }

  /// Use `std::num::Saturating::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Saturating::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Saturating::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::num::Saturating::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if self is negative and false if the number is zero or positive.
  pub fn is_negative(self) -> bool { unimplemented!() }

  /// Returns true if self is positive and false if the number is zero or negative.
  pub fn is_positive(self) -> bool { unimplemented!() }

  /// Returns true if and only if self == 2^k for some k.
  pub fn is_power_of_two(self) -> bool { unimplemented!() }

  /// Use `std::num::Saturating::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Use `std::num::Saturating::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Saturating::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::num::Saturating::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::num::Saturating::mul(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn mul(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::mul_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn mul_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Use `std::num::Saturating::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Saturating::neg(self)` to obtain `Saturating<isize>`.
  pub fn neg(self) -> Saturating<isize> { unimplemented!() }

  /// Use `std::num::Saturating::not(self)` to obtain `Saturating<usize>`.
  pub fn not(self) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::partial_cmp(&self, other: &Saturating<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Saturating<T>) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::product(iter: I)` to obtain `Saturating<u8>where I: Iterator<Item = Saturating<u8>>,`.
  pub fn product(iter: I) -> Saturating<u8>where I: Iterator<Item = Saturating<u8>>, { unimplemented!() }

  /// Use `std::num::Saturating::rem(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn rem(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::rem_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn rem_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Reverses the bit pattern of the integer.
  pub fn reverse_bits(self) -> Saturating<usize> { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, saturating the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> Saturating<usize> { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, saturating the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> Saturating<usize> { unimplemented!() }

  /// Returns a number representing sign of self.
  pub fn signum(self) -> Saturating<isize> { unimplemented!() }

  /// Use `std::num::Saturating::sub(self, other: Saturating<usize>)` to obtain `Saturating<usize>`.
  pub fn sub(self, other: Saturating<usize>) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::sub_assign(&mut self, other: Saturating<usize>)` to obtain `()`.
  pub fn sub_assign(&mut self, other: Saturating<usize>) -> () { unimplemented!() }

  /// Use `std::num::Saturating::sum(iter: I)` to obtain `Saturating<u8>where I: Iterator<Item = Saturating<u8>>,`.
  pub fn sum(iter: I) -> Saturating<u8>where I: Iterator<Item = Saturating<u8>>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> Saturating<usize> { unimplemented!() }

  /// Converts self to big endian from the target’s endianness.
  pub fn to_be(self) -> Saturating<usize> { unimplemented!() }

  /// Converts self to little endian from the target’s endianness.
  pub fn to_le(self) -> Saturating<usize> { unimplemented!() }

  /// Use `std::num::Saturating::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::num::Saturating::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Use `std::num::Saturating::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::num::Saturating::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::num::Saturating::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
