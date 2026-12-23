use std::num::Complex;

/// A complex number.
impl Complex {

  /// Use `std::num::Complex::add(self, rhs: Complex<T>)` to obtain `<Complex<T> as Add>::Output`.
  pub fn add(self, rhs: Complex<T>) -> <Complex<T> as Add>::Output { unimplemented!() }

  /// Use `std::num::Complex::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::num::Complex::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::num::Complex::clone(&self)` to obtain `Complex<T>`.
  pub fn clone(&self) -> Complex<T> { unimplemented!() }

  /// Use `std::num::Complex::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::num::Complex::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::num::Complex::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// The complex conjugate of a complex number.
  pub fn conjugate(self) -> Complex<T> { unimplemented!() }

  /// Use `std::num::Complex::default()` to obtain `Complex<T>`.
  pub fn default() -> Complex<T> { unimplemented!() }

  /// Use `std::num::Complex::eq(&self, other: &Complex<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Complex<T>) -> bool { unimplemented!() }

  /// Use `std::num::Complex::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::num::Complex::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Negate a complex number.
  pub fn neg(self) -> <Complex<T> as Neg>::Output { unimplemented!() }

  /// Create a new complex number from a real and imaginary component.
  pub fn new(re: T, im: T) -> Complex<T> { unimplemented!() }

  /// Use `std::num::Complex::sub(self, rhs: Complex<T>)` to obtain `<Complex<T> as Sub>::Output`.
  pub fn sub(self, rhs: Complex<T>) -> <Complex<T> as Sub>::Output { unimplemented!() }

  /// Use `std::num::Complex::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::num::Complex::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::num::Complex::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::num::Complex::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
