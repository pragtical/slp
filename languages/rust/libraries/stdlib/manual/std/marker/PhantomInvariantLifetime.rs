use std::marker::PhantomInvariantLifetime;

/// Zero-sized type used to mark a lifetime as invariant.
impl PhantomInvariantLifetime {

  /// Use `std::marker::PhantomInvariantLifetime::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::clone(&self)` to obtain `PhantomInvariantLifetime<'a>`.
  pub fn clone(&self) -> PhantomInvariantLifetime<'a> { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::cmp(&self, other: &PhantomInvariantLifetime<'a>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &PhantomInvariantLifetime<'a>) -> Ordering { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::default()` to obtain `PhantomInvariantLifetime<'a>`.
  pub fn default() -> PhantomInvariantLifetime<'a> { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::eq(&self, other: &PhantomInvariantLifetime<'a>)` to obtain `bool`.
  pub fn eq(&self, other: &PhantomInvariantLifetime<'a>) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Constructs a new instance of the variance marker.
  pub fn new() -> PhantomInvariantLifetime<'_> { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::partial_cmp(&self, other: &PhantomInvariantLifetime<'a>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &PhantomInvariantLifetime<'a>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::marker::PhantomInvariantLifetime::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
