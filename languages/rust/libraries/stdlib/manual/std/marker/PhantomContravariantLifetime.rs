use std::marker::PhantomContravariantLifetime;

/// Zero-sized type used to mark a lifetime as contravariant.
impl PhantomContravariantLifetime {

  /// Use `std::marker::PhantomContravariantLifetime::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::clone(&self)` to obtain `PhantomContravariantLifetime<'a>`.
  pub fn clone(&self) -> PhantomContravariantLifetime<'a> { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::cmp(&self, other: &PhantomContravariantLifetime<'a>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &PhantomContravariantLifetime<'a>) -> Ordering { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::default()` to obtain `PhantomContravariantLifetime<'a>`.
  pub fn default() -> PhantomContravariantLifetime<'a> { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::eq(&self, other: &PhantomContravariantLifetime<'a>)` to obtain `bool`.
  pub fn eq(&self, other: &PhantomContravariantLifetime<'a>) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Constructs a new instance of the variance marker.
  pub fn new() -> PhantomContravariantLifetime<'_> { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::partial_cmp( &self, other: &PhantomContravariantLifetime<'a>, )` to obtain `Option<Ordering>`.
  pub fn partial_cmp( &self, other: &PhantomContravariantLifetime<'a>, ) -> Option<Ordering> { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::marker::PhantomContravariantLifetime::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
