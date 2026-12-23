use std::async_iter::FromIter;

/// An async iterator that was created from iterator.
impl FromIter {

  /// Use `std::async_iter::FromIter::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::async_iter::FromIter::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::async_iter::FromIter::clone(&self)` to obtain `FromIter<I>`.
  pub fn clone(&self) -> FromIter<I> { unimplemented!() }

  /// Use `std::async_iter::FromIter::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::async_iter::FromIter::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::async_iter::FromIter::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::async_iter::FromIter::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::async_iter::FromIter::into_async_iter(self)` to obtain `<I as IntoAsyncIterator>::IntoAsyncIter`.
  pub fn into_async_iter(self) -> <I as IntoAsyncIterator>::IntoAsyncIter { unimplemented!() }

  /// Use `std::async_iter::FromIter::poll_next( self: Pin<&mut FromIter<I>>, _cx: &mut Context<'_>, )` to obtain `Poll<Option<<FromIter<I> as AsyncIterator>::Item>>`.
  pub fn poll_next( self: Pin<&mut FromIter<I>>, _cx: &mut Context<'_>, ) -> Poll<Option<<FromIter<I> as AsyncIterator>::Item>> { unimplemented!() }

  /// Use `std::async_iter::FromIter::size_hint(&self)` to obtain `(usize, Option<usize>)`.
  pub fn size_hint(&self) -> (usize, Option<usize>) { unimplemented!() }

  /// Use `std::async_iter::FromIter::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::async_iter::FromIter::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::async_iter::FromIter::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::async_iter::FromIter::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
