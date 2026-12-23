use std::task::Context;

/// The context of an asynchronous task.
impl Context {

  /// Use `std::task::Context::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::task::Context::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a reference to the extension data for the current task.
  pub fn ext(&mut self) -> &mut (dyn Any + 'static) { unimplemented!() }

  /// Use `std::task::Context::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Creates a new Context from a &Waker.
  pub fn from_waker(waker: &'a Waker) -> Context<'a> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns a reference to the LocalWaker for the current task.
  pub fn local_waker(&self) -> &'a LocalWaker { unimplemented!() }

  /// Use `std::task::Context::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::task::Context::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::task::Context::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns a reference to the Waker for the current task.
  pub fn waker(&self) -> &'a Waker { unimplemented!() }

}
