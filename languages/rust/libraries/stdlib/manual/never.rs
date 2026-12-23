/// The ! type, also called “never”.
impl never {

  /// Use `never::as_mut(&mut self)` to obtain `&mut T`.
  pub fn as_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `never::as_ref(&self)` to obtain `&T`.
  pub fn as_ref(&self) -> &T { unimplemented!() }

  /// Use `never::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `never::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `never::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `never::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `never::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `never::clone(&self)` to obtain `!`.
  pub fn clone(&self) -> ! { unimplemented!() }

  /// Use `never::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `never::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `never::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `never::cmp(&self, _: &!)` to obtain `Ordering`.
  pub fn cmp(&self, _: &!) -> Ordering { unimplemented!() }

  /// Use `never::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `never::eq(&self, _: &!)` to obtain `bool`.
  pub fn eq(&self, _: &!) -> bool { unimplemented!() }

  /// Use `never::fmt(&self, _: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, _: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `never::from(never: !)` to obtain `TryFromIntError`.
  pub fn from(never: !) -> TryFromIntError { unimplemented!() }

  /// Use `never::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `never::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `never::hash(&self, _: &mut H)` to obtain `()`.
  pub fn hash(&self, _: &mut H) -> () { unimplemented!() }

  /// Use `never::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `never::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `never::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `never::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `never::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `never::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `never::not(self)` to obtain `!`.
  pub fn not(self) -> ! { unimplemented!() }

  /// Use `never::partial_cmp(&self, _: &!)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, _: &!) -> Option<Ordering> { unimplemented!() }

  /// Use `never::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `never::report(self)` to obtain `ExitCode`.
  pub fn report(self) -> ExitCode { unimplemented!() }

  /// Use `never::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `never::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `never::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `never::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `never::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `never::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
