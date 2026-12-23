use std::marker::PhantomCovariant;

/// Zero-sized type used to mark a type parameter as covariant.
impl PhantomCovariant {

  /// Use `std::marker::PhantomCovariant::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::clone(&self)` to obtain `PhantomCovariant<T>`.
  pub fn clone(&self) -> PhantomCovariant<T> { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::cmp(&self, _: &PhantomCovariant<T>)` to obtain `Ordering`.
  pub fn cmp(&self, _: &PhantomCovariant<T>) -> Ordering { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::default()` to obtain `PhantomCovariant<T>`.
  pub fn default() -> PhantomCovariant<T> { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::eq(&self, _: &PhantomCovariant<T>)` to obtain `bool`.
  pub fn eq(&self, _: &PhantomCovariant<T>) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::hash(&self, _: &mut H)` to obtain `()`.
  pub fn hash(&self, _: &mut H) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Constructs a new instance of the variance marker.
  pub fn new() -> PhantomCovariant<T> { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::partial_cmp(&self, _: &PhantomCovariant<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, _: &PhantomCovariant<T>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::marker::PhantomCovariant::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
