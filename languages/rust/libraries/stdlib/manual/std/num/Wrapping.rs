use std::num::Wrapping;

/// Provides intentionally-wrapped arithmetic on T.
impl Wrapping {

  /// Computes the absolute value of self, wrapping around at the boundary of the type.
  pub fn abs(self) -> Wrapping<isize> { unimplemented!() }

  /// Use `std::num::Wrapping::add(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn add(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::add_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn add_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::bitand(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn bitand(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::bitand_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::bitor(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn bitor(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::bitor_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::bitxor(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn bitxor(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::bitxor_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::num::Wrapping::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::num::Wrapping::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::num::Wrapping::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::num::Wrapping::clone(&self)` to obtain `Wrapping<T>`.
  pub fn clone(&self) -> Wrapping<T> { unimplemented!() }

  /// Use `std::num::Wrapping::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::cmp(&self, other: &Wrapping<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Wrapping<T>) -> Ordering { unimplemented!() }

  /// Returns the number of ones in the binary representation of self.
  pub fn count_ones(self) -> u32 { unimplemented!() }

  /// Returns the number of zeros in the binary representation of self.
  pub fn count_zeros(self) -> u32 { unimplemented!() }

  /// Use `std::num::Wrapping::default()` to obtain `Wrapping<T>`.
  pub fn default() -> Wrapping<T> { unimplemented!() }

  /// Use `std::num::Wrapping::div(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn div(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::div_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn div_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::eq(&self, other: &Wrapping<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Wrapping<T>) -> bool { unimplemented!() }

  /// Use `std::num::Wrapping::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Converts an integer from big endian to the target’s endianness.
  pub fn from_be(x: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Converts an integer from little endian to the target’s endianness.
  pub fn from_le(x: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Wrapping::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Wrapping::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if self is negative and false if the number is zero or positive.
  pub fn is_negative(self) -> bool { unimplemented!() }

  /// Returns true if self is positive and false if the number is zero or negative.
  pub fn is_positive(self) -> bool { unimplemented!() }

  /// Returns true if and only if self == 2^k for some k.
  pub fn is_power_of_two(self) -> bool { unimplemented!() }

  /// Use `std::num::Wrapping::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of self.
  pub fn leading_zeros(self) -> u32 { unimplemented!() }

  /// Use `std::num::Wrapping::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Wrapping::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::num::Wrapping::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::num::Wrapping::mul(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn mul(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::mul_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn mul_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::num::Wrapping::neg(self)` to obtain `Wrapping<usize>`.
  pub fn neg(self) -> Wrapping<usize> { unimplemented!() }

  /// Returns the smallest power of two greater than or equal to self.
  pub fn next_power_of_two(self) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::not(self)` to obtain `Wrapping<usize>`.
  pub fn not(self) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::partial_cmp(&self, other: &Wrapping<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Wrapping<T>) -> Option<Ordering> { unimplemented!() }

  /// Raises self to the power of exp, using exponentiation by squaring.
  pub fn pow(self, exp: u32) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::product(iter: I)` to obtain `Wrapping<i8>where I: Iterator<Item = Wrapping<i8>>,`.
  pub fn product(iter: I) -> Wrapping<i8>where I: Iterator<Item = Wrapping<i8>>, { unimplemented!() }

  /// Use `std::num::Wrapping::rem(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn rem(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::rem_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn rem_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Reverses the bit pattern of the integer.
  pub fn reverse_bits(self) -> Wrapping<usize> { unimplemented!() }

  /// Shifts the bits to the left by a specified amount, n, wrapping the truncated bits to the end of the resulting integer.
  pub fn rotate_left(self, n: u32) -> Wrapping<usize> { unimplemented!() }

  /// Shifts the bits to the right by a specified amount, n, wrapping the truncated bits to the beginning of the resulting integer.
  pub fn rotate_right(self, n: u32) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::shl(self, other: &usize)` to obtain `<Wrapping<u8> as Shl<usize>>::Output`.
  pub fn shl(self, other: &usize) -> <Wrapping<u8> as Shl<usize>>::Output { unimplemented!() }

  /// Use `std::num::Wrapping::shl_assign(&mut self, other: &usize)` to obtain `()`.
  pub fn shl_assign(&mut self, other: &usize) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::shr(self, other: &usize)` to obtain `<Wrapping<u8> as Shr<usize>>::Output`.
  pub fn shr(self, other: &usize) -> <Wrapping<u8> as Shr<usize>>::Output { unimplemented!() }

  /// Use `std::num::Wrapping::shr_assign(&mut self, other: &usize)` to obtain `()`.
  pub fn shr_assign(&mut self, other: &usize) -> () { unimplemented!() }

  /// Returns a number representing sign of self.
  pub fn signum(self) -> Wrapping<isize> { unimplemented!() }

  /// Use `std::num::Wrapping::sub(self, other: Wrapping<usize>)` to obtain `Wrapping<usize>`.
  pub fn sub(self, other: Wrapping<usize>) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::sub_assign(&mut self, other: Wrapping<usize>)` to obtain `()`.
  pub fn sub_assign(&mut self, other: Wrapping<usize>) -> () { unimplemented!() }

  /// Use `std::num::Wrapping::sum(iter: I)` to obtain `Wrapping<i8>where I: Iterator<Item = Wrapping<i8>>,`.
  pub fn sum(iter: I) -> Wrapping<i8>where I: Iterator<Item = Wrapping<i8>>, { unimplemented!() }

  /// Reverses the byte order of the integer.
  pub fn swap_bytes(self) -> Wrapping<usize> { unimplemented!() }

  /// Converts self to big endian from the target’s endianness.
  pub fn to_be(self) -> Wrapping<usize> { unimplemented!() }

  /// Converts self to little endian from the target’s endianness.
  pub fn to_le(self) -> Wrapping<usize> { unimplemented!() }

  /// Use `std::num::Wrapping::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::num::Wrapping::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of self.
  pub fn trailing_zeros(self) -> u32 { unimplemented!() }

  /// Use `std::num::Wrapping::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::num::Wrapping::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::num::Wrapping::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
