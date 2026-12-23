use std::task::ContextBuilder;

/// A Builder used to construct a Context instance with support for LocalWaker.
impl ContextBuilder {

  /// Use `std::task::ContextBuilder::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::task::ContextBuilder::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Builds the Context.
  pub fn build(self) -> Context<'a> { unimplemented!() }

  /// Sets the value for the extension data on Context.
  pub fn ext(self, data: &'a mut (dyn Any + 'static)) -> ContextBuilder<'a> { unimplemented!() }

  /// Use `std::task::ContextBuilder::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a ContextBuilder from an existing Context.
  pub fn from(cx: &'a mut Context<'_>) -> ContextBuilder<'a> { unimplemented!() }

  /// Creates a ContextBuilder from a Waker.
  pub fn from_waker(waker: &'a Waker) -> ContextBuilder<'a> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Sets the value for the local waker on Context.
  pub fn local_waker( self, local_waker: &'a LocalWaker, ) -> ContextBuilder<'a> { unimplemented!() }

  /// Use `std::task::ContextBuilder::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::task::ContextBuilder::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::task::ContextBuilder::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Sets the value for the waker on Context.
  pub fn waker(self, waker: &'a Waker) -> ContextBuilder<'a> { unimplemented!() }

}
