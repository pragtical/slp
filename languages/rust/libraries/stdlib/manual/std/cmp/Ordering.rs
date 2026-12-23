use std::cmp::Ordering;

/// An Ordering is the result of a comparison between two values.
impl Ordering {

  /// Use `std::cmp::Ordering::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cmp::Ordering::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cmp::Ordering::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cmp::Ordering::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::cmp::Ordering::clone(&self)` to obtain `Ordering`.
  pub fn clone(&self) -> Ordering { unimplemented!() }

  /// Use `std::cmp::Ordering::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::cmp::Ordering::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::cmp::Ordering::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::cmp::Ordering::cmp(&self, other: &Ordering)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Ordering) -> Ordering { unimplemented!() }

  /// Use `std::cmp::Ordering::eq(&self, other: &Ordering)` to obtain `bool`.
  pub fn eq(&self, other: &Ordering) -> bool { unimplemented!() }

  /// Use `std::cmp::Ordering::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::cmp::Ordering::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::cmp::Ordering::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::cmp::Ordering::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::cmp::Ordering::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the ordering is the Equal variant.
  pub fn is_eq(self) -> bool { unimplemented!() }

  /// Returns true if the ordering is either the Greater or Equal variant.
  pub fn is_ge(self) -> bool { unimplemented!() }

  /// Returns true if the ordering is the Greater variant.
  pub fn is_gt(self) -> bool { unimplemented!() }

  /// Returns true if the ordering is either the Less or Equal variant.
  pub fn is_le(self) -> bool { unimplemented!() }

  /// Returns true if the ordering is the Less variant.
  pub fn is_lt(self) -> bool { unimplemented!() }

  /// Returns true if the ordering is not the Equal variant.
  pub fn is_ne(self) -> bool { unimplemented!() }

  /// Use `std::cmp::Ordering::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::cmp::Ordering::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::cmp::Ordering::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cmp::Ordering::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cmp::Ordering::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::cmp::Ordering::partial_cmp(&self, other: &Ordering)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Ordering) -> Option<Ordering> { unimplemented!() }

  /// Reverses the Ordering.
  pub fn reverse(self) -> Ordering { unimplemented!() }

  /// Chains two orderings.
  pub fn then(self, other: Ordering) -> Ordering { unimplemented!() }

  /// Chains the ordering with the given function.
  pub fn then_with(self, f: F) -> Orderingwhere F: FnOnce() -> Ordering, { unimplemented!() }

  /// Use `std::cmp::Ordering::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::cmp::Ordering::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cmp::Ordering::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cmp::Ordering::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
