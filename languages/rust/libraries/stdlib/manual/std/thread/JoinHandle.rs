use std::thread::JoinHandle;

/// An owned permission to join on a thread (block on its termination).
impl JoinHandle {

  /// Use `std::thread::JoinHandle::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::thread::JoinHandle::as_pthread_t(&self)` to obtain `RawPthread`.
  pub fn as_pthread_t(&self) -> RawPthread { unimplemented!() }

  /// Use `std::thread::JoinHandle::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::thread::JoinHandle::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::thread::JoinHandle::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::thread::JoinHandle::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::thread::JoinHandle::from(join_handle: JoinHandle<T>)` to obtain `OwnedHandle`.
  pub fn from(join_handle: JoinHandle<T>) -> OwnedHandle { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::thread::JoinHandle::into_pthread_t(self)` to obtain `RawPthread`.
  pub fn into_pthread_t(self) -> RawPthread { unimplemented!() }

  /// Use `std::thread::JoinHandle::into_raw_handle(self)` to obtain `RawHandle`.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

  /// Checks if the associated thread has finished running its main function.
  pub fn is_finished(&self) -> bool { unimplemented!() }

  /// Waits for the associated thread to finish.
  pub fn join(self) -> Result<T> { unimplemented!() }

  /// Extracts a handle to the underlying thread.
  pub fn thread(&self) -> &Thread { unimplemented!() }

  /// Use `std::thread::JoinHandle::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::thread::JoinHandle::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::thread::JoinHandle::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
