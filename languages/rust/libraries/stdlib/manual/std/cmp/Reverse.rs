use std::cmp::Reverse;

/// A helper struct for reverse ordering.
impl Reverse {

  /// Use `std::cmp::Reverse::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cmp::Reverse::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cmp::Reverse::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cmp::Reverse::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::cmp::Reverse::clone(&self)` to obtain `Reverse<T>`.
  pub fn clone(&self) -> Reverse<T> { unimplemented!() }

  /// Use `std::cmp::Reverse::clone_from(&mut self, source: &Reverse<T>)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Reverse<T>) -> () { unimplemented!() }

  /// Use `std::cmp::Reverse::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::cmp::Reverse::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::cmp::Reverse::cmp(&self, other: &Reverse<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Reverse<T>) -> Ordering { unimplemented!() }

  /// Use `std::cmp::Reverse::default()` to obtain `Reverse<T>`.
  pub fn default() -> Reverse<T> { unimplemented!() }

  /// Use `std::cmp::Reverse::eq(&self, other: &Reverse<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Reverse<T>) -> bool { unimplemented!() }

  /// Use `std::cmp::Reverse::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::cmp::Reverse::ge(&self, other: &Reverse<T>)` to obtain `bool`.
  pub fn ge(&self, other: &Reverse<T>) -> bool { unimplemented!() }

  /// Use `std::cmp::Reverse::gt(&self, other: &Reverse<T>)` to obtain `bool`.
  pub fn gt(&self, other: &Reverse<T>) -> bool { unimplemented!() }

  /// Use `std::cmp::Reverse::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::cmp::Reverse::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::cmp::Reverse::le(&self, other: &Reverse<T>)` to obtain `bool`.
  pub fn le(&self, other: &Reverse<T>) -> bool { unimplemented!() }

  /// Use `std::cmp::Reverse::lt(&self, other: &Reverse<T>)` to obtain `bool`.
  pub fn lt(&self, other: &Reverse<T>) -> bool { unimplemented!() }

  /// Use `std::cmp::Reverse::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cmp::Reverse::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cmp::Reverse::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::cmp::Reverse::partial_cmp(&self, other: &Reverse<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Reverse<T>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::cmp::Reverse::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::cmp::Reverse::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cmp::Reverse::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cmp::Reverse::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
