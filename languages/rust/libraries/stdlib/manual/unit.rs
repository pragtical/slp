/// The () type, also called “unit”.
impl unit {

  /// Use `unit::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `unit::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `unit::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `unit::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `unit::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `unit::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `unit::cmp(&self, _other: &())` to obtain `Ordering`.
  pub fn cmp(&self, _other: &()) -> Ordering { unimplemented!() }

  /// Returns the default value of ()
  pub fn default() -> () { unimplemented!() }

  /// Use `unit::eq(&self, _other: &())` to obtain `bool`.
  pub fn eq(&self, _other: &()) -> bool { unimplemented!() }

  /// Use `unit::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `unit::extend_one(&mut self, _item: ())` to obtain `()`.
  pub fn extend_one(&mut self, _item: ()) -> () { unimplemented!() }

  /// Use `unit::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `unit::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `unit::from_iter(iter: I)` to obtain `()`.
  pub fn from_iter(iter: I) -> () { unimplemented!() }

  /// Use `unit::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `unit::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `unit::hash(&self, _state: &mut H)` to obtain `()`.
  pub fn hash(&self, _state: &mut H) -> () { unimplemented!() }

  /// Use `unit::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `unit::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `unit::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `unit::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `unit::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `unit::ne(&self, _other: &())` to obtain `bool`.
  pub fn ne(&self, _other: &()) -> bool { unimplemented!() }

  /// Use `unit::partial_cmp(&self, _: &())` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, _: &()) -> Option<Ordering> { unimplemented!() }

  /// Use `unit::report(self)` to obtain `ExitCode`.
  pub fn report(self) -> ExitCode { unimplemented!() }

  /// Use `unit::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `unit::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `unit::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `unit::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
