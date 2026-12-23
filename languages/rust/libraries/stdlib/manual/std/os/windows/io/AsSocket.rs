use std::os::windows::io::AsSocket;

/// A trait to borrow the socket from an underlying object.
impl AsSocket {

  /// Borrows the socket.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

}
