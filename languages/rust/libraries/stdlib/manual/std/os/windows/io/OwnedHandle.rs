use std::os::windows::io::OwnedHandle;

/// An owned handle.
impl OwnedHandle {

  /// Use `std::os::windows::io::OwnedHandle::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Takes ownership of a Child’s process handle.
  pub fn from(child: Child) -> OwnedHandle { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::from_raw_handle(handle: RawHandle)` to obtain `Self`.
  pub fn from_raw_handle(handle: RawHandle) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::into_raw_handle(self)` to obtain `RawHandle`.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::is_terminal(&self)` to obtain `bool`.
  pub fn is_terminal(&self) -> bool { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Creates a new OwnedHandle instance that shares the same underlying object as the existing OwnedHandle instance.
  pub fn try_clone(&self) -> Result<Self> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::try_from( handle_or_invalid: HandleOrInvalid, )` to obtain `Result<Self, InvalidHandleError>`.
  pub fn try_from( handle_or_invalid: HandleOrInvalid, ) -> Result<Self, InvalidHandleError> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedHandle::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
