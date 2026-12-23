use std::future::Ready;

/// A future that is immediately ready with a value.
impl Ready {

  /// Use `std::future::Ready::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::future::Ready::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::future::Ready::clone(&self)` to obtain `Ready<T> ⓘ`.
  pub fn clone(&self) -> Ready<T> ⓘ { unimplemented!() }

  /// Use `std::future::Ready::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::future::Ready::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::future::Ready::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::future::Ready::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::future::Ready::into_future(self)` to obtain `<F as IntoFuture>::IntoFuture`.
  pub fn into_future(self) -> <F as IntoFuture>::IntoFuture { unimplemented!() }

  /// Consumes the Ready, returning the wrapped value.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Use `std::future::Ready::poll(self: Pin<&mut Ready<T>>, _cx: &mut Context<'_>)` to obtain `Poll<T>`.
  pub fn poll(self: Pin<&mut Ready<T>>, _cx: &mut Context<'_>) -> Poll<T> { unimplemented!() }

  /// Use `std::future::Ready::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::future::Ready::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::future::Ready::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::future::Ready::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
