use std::os::windows::io::BorrowedSocket;

/// A borrowed socket.
impl BorrowedSocket {

  /// Use `std::os::windows::io::BorrowedSocket::as_raw_socket(&self)` to obtain `RawSocket`.
  pub fn as_raw_socket(&self) -> RawSocket { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a BorrowedSocket holding the given raw socket.
  pub fn borrow_raw(socket: RawSocket) -> Self { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Creates a new OwnedSocket instance that shares the same underlying object as the existing BorrowedSocket instance.
  pub fn try_clone_to_owned(&self) -> Result<OwnedSocket> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::windows::io::BorrowedSocket::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
