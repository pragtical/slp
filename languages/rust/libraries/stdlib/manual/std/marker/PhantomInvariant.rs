use std::marker::PhantomInvariant;

/// Zero-sized type used to mark a type parameter as invariant.
impl PhantomInvariant {

  /// Use `std::marker::PhantomInvariant::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::clone(&self)` to obtain `PhantomInvariant<T>`.
  pub fn clone(&self) -> PhantomInvariant<T> { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::cmp(&self, _: &PhantomInvariant<T>)` to obtain `Ordering`.
  pub fn cmp(&self, _: &PhantomInvariant<T>) -> Ordering { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::default()` to obtain `PhantomInvariant<T>`.
  pub fn default() -> PhantomInvariant<T> { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::eq(&self, _: &PhantomInvariant<T>)` to obtain `bool`.
  pub fn eq(&self, _: &PhantomInvariant<T>) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::hash(&self, _: &mut H)` to obtain `()`.
  pub fn hash(&self, _: &mut H) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Constructs a new instance of the variance marker.
  pub fn new() -> PhantomInvariant<T> { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::partial_cmp(&self, _: &PhantomInvariant<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, _: &PhantomInvariant<T>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::marker::PhantomInvariant::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
