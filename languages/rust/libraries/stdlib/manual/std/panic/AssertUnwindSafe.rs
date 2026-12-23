use std::panic::AssertUnwindSafe;

/// A simple wrapper around a type to assert that it is unwind safe.
impl AssertUnwindSafe {

  /// Use `std::panic::AssertUnwindSafe::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::call_once(self, _args: ())` to obtain `R`.
  pub fn call_once(self, _args: ()) -> R { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::default()` to obtain `AssertUnwindSafe<T> ⓘ`.
  pub fn default() -> AssertUnwindSafe<T> ⓘ { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::from(value: T)` to obtain `AssertUnwindSafe<T> ⓘ`.
  pub fn from(value: T) -> AssertUnwindSafe<T> ⓘ { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::into_async_iter(self)` to obtain `<I as IntoAsyncIterator>::IntoAsyncIter`.
  pub fn into_async_iter(self) -> <I as IntoAsyncIterator>::IntoAsyncIter { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::into_future(self)` to obtain `<F as IntoFuture>::IntoFuture`.
  pub fn into_future(self) -> <F as IntoFuture>::IntoFuture { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::poll( self: Pin<&mut AssertUnwindSafe<F>>, cx: &mut Context<'_>, )` to obtain `Poll<<AssertUnwindSafe<F> as Future>::Output>`.
  pub fn poll( self: Pin<&mut AssertUnwindSafe<F>>, cx: &mut Context<'_>, ) -> Poll<<AssertUnwindSafe<F> as Future>::Output> { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::poll_next( self: Pin<&mut AssertUnwindSafe<S>>, cx: &mut Context<'_>, )` to obtain `Poll<Option<<S as AsyncIterator>::Item>>`.
  pub fn poll_next( self: Pin<&mut AssertUnwindSafe<S>>, cx: &mut Context<'_>, ) -> Poll<Option<<S as AsyncIterator>::Item>> { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::size_hint(&self)` to obtain `(usize, Option<usize>)`.
  pub fn size_hint(&self) -> (usize, Option<usize>) { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::panic::AssertUnwindSafe::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
