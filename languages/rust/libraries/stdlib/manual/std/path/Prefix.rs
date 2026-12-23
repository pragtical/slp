use std::path::Prefix;

/// Windows path prefixes, e.g., C: or \\server\share.
impl Prefix {

  /// Use `std::path::Prefix::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::path::Prefix::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::path::Prefix::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::Prefix::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::path::Prefix::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::path::Prefix::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::path::Prefix::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::path::Prefix::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::path::Prefix::cmp(&self, other: &Self)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Self) -> Ordering { unimplemented!() }

  /// Use `std::path::Prefix::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::path::Prefix::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::path::Prefix::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::Prefix::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::Prefix::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::path::Prefix::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Determines if the prefix is verbatim, i.e., begins with \\?\.
  pub fn is_verbatim(&self) -> bool { unimplemented!() }

  /// Use `std::path::Prefix::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::Prefix::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::Prefix::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::Prefix::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::Prefix::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::Prefix::partial_cmp(&self, other: &Self)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Self) -> Option<Ordering> { unimplemented!() }

  /// Use `std::path::Prefix::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::path::Prefix::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::path::Prefix::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::path::Prefix::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
