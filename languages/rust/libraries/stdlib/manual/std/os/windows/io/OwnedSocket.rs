use std::os::windows::io::OwnedSocket;

/// An owned socket.
impl OwnedSocket {

  /// Use `std::os::windows::io::OwnedSocket::as_raw_socket(&self)` to obtain `RawSocket`.
  pub fn as_raw_socket(&self) -> RawSocket { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::from(owned: OwnedSocket)` to obtain `Self`.
  pub fn from(owned: OwnedSocket) -> Self { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::from_raw_socket(socket: RawSocket)` to obtain `Self`.
  pub fn from_raw_socket(socket: RawSocket) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::into_raw_socket(self)` to obtain `RawSocket`.
  pub fn into_raw_socket(self) -> RawSocket { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Creates a new OwnedSocket instance that shares the same underlying object as the existing OwnedSocket instance.
  pub fn try_clone(&self) -> Result<Self> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::windows::io::OwnedSocket::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
