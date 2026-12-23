use std::os::windows::io::BorrowedHandle;

/// A borrowed handle.
impl BorrowedHandle {

  /// Use `std::os::windows::io::BorrowedHandle::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a BorrowedHandle holding the given raw handle.
  pub fn borrow_raw(handle: RawHandle) -> Self { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::is_terminal(&self)` to obtain `bool`.
  pub fn is_terminal(&self) -> bool { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Creates a new OwnedHandle instance that shares the same underlying object as the existing BorrowedHandle instance.
  pub fn try_clone_to_owned(&self) -> Result<OwnedHandle> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedHandle::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
