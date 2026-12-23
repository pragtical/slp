use std::task::Poll;

/// Indicates whether a value is available or if the current task has been scheduled to receive a wakeup instead.
impl Poll {

  /// Use `std::task::Poll::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::task::Poll::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::task::Poll::branch( self, )` to obtain `ControlFlow<<Poll<Result<T, E>> as Try>::Residual, <Poll<Result<T, E>> as Try>::Output>`.
  pub fn branch( self, ) -> ControlFlow<<Poll<Result<T, E>> as Try>::Residual, <Poll<Result<T, E>> as Try>::Output> { unimplemented!() }

  /// Use `std::task::Poll::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::task::Poll::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::task::Poll::clone(&self)` to obtain `Poll<T>`.
  pub fn clone(&self) -> Poll<T> { unimplemented!() }

  /// Use `std::task::Poll::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::task::Poll::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::task::Poll::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::task::Poll::cmp(&self, other: &Poll<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Poll<T>) -> Ordering { unimplemented!() }

  /// Use `std::task::Poll::eq(&self, other: &Poll<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Poll<T>) -> bool { unimplemented!() }

  /// Use `std::task::Poll::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Moves the value into a Poll::Ready to make a Poll<T>.
  pub fn from(t: T) -> Poll<T> { unimplemented!() }

  /// Use `std::task::Poll::from_output(c: <Poll<Result<T, E>> as Try>::Output)` to obtain `Poll<Result<T, E>>`.
  pub fn from_output(c: <Poll<Result<T, E>> as Try>::Output) -> Poll<Result<T, E>> { unimplemented!() }

  /// Use `std::task::Poll::from_residual(x: Result<!, E>)` to obtain `Poll<Result<T, F>>`.
  pub fn from_residual(x: Result<!, E>) -> Poll<Result<T, F>> { unimplemented!() }

  /// Use `std::task::Poll::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::task::Poll::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::task::Poll::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::task::Poll::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the poll is a Pending value.
  pub fn is_pending(&self) -> bool { unimplemented!() }

  /// Returns true if the poll is a Poll::Ready value.
  pub fn is_ready(&self) -> bool { unimplemented!() }

  /// Use `std::task::Poll::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::task::Poll::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Maps a Poll<T> to Poll<U> by applying a function to a contained value.
  pub fn map(self, f: F) -> Poll<U>where F: FnOnce(T) -> U, { unimplemented!() }

  /// Maps a Poll::Ready<Result<T, E>> to Poll::Ready<Result<T, U>> by applying a function to a contained Poll::Ready(Err) value, leaving all other variants untouched.
  pub fn map_err(self, f: F) -> Poll<Result<T, U>>where F: FnOnce(E) -> U, { unimplemented!() }

  /// Maps a Poll<Result<T, E>> to Poll<Result<U, E>> by applying a function to a contained Poll::Ready(Ok) value, leaving all other variants untouched.
  pub fn map_ok(self, f: F) -> Poll<Result<U, E>>where F: FnOnce(T) -> U, { unimplemented!() }

  /// Use `std::task::Poll::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::task::Poll::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::task::Poll::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::task::Poll::partial_cmp(&self, other: &Poll<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Poll<T>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::task::Poll::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::task::Poll::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::task::Poll::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::task::Poll::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
