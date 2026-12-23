use std::marker::PhantomCovariantLifetime;

/// Zero-sized type used to mark a lifetime as covariant.
impl PhantomCovariantLifetime {

  /// Use `std::marker::PhantomCovariantLifetime::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::clone(&self)` to obtain `PhantomCovariantLifetime<'a>`.
  pub fn clone(&self) -> PhantomCovariantLifetime<'a> { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::cmp(&self, other: &PhantomCovariantLifetime<'a>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &PhantomCovariantLifetime<'a>) -> Ordering { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::default()` to obtain `PhantomCovariantLifetime<'a>`.
  pub fn default() -> PhantomCovariantLifetime<'a> { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::eq(&self, other: &PhantomCovariantLifetime<'a>)` to obtain `bool`.
  pub fn eq(&self, other: &PhantomCovariantLifetime<'a>) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Constructs a new instance of the variance marker.
  pub fn new() -> PhantomCovariantLifetime<'_> { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::partial_cmp(&self, other: &PhantomCovariantLifetime<'a>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &PhantomCovariantLifetime<'a>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::marker::PhantomCovariantLifetime::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
