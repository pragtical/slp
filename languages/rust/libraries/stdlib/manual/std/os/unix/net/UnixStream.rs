use std::os::unix::net::UnixStream;

/// A Unix stream socket.
impl UnixStream {

  /// Use `std::os::unix::net::UnixStream::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Connects to the socket named by path.
  pub fn connect(path: P) -> Result<UnixStream> { unimplemented!() }

  /// Connects to the socket specified by address.
  pub fn connect_addr(socket_addr: &SocketAddr) -> Result<UnixStream> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::flush(&mut self)` to obtain `Result<()>`.
  pub fn flush(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::from(owned: OwnedFd)` to obtain `Self`.
  pub fn from(owned: OwnedFd) -> Self { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::from_raw_fd(fd: RawFd)` to obtain `UnixStream ⓘ`.
  pub fn from_raw_fd(fd: RawFd) -> UnixStream ⓘ { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Returns the socket address of the local half of this connection.
  pub fn local_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Creates an unnamed pair of connected sockets.
  pub fn pair() -> Result<(UnixStream, UnixStream)> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::passcred(&self)` to obtain `Result<bool>`.
  pub fn passcred(&self) -> Result<bool> { unimplemented!() }

  /// Receives data on the socket from the remote address to which it is connected, without removing that data from the queue. On success, returns the number of bytes peeked.
  pub fn peek(&self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Returns the socket address of the remote half of this connection.
  pub fn peer_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Gets the peer credentials for this Unix domain socket.
  pub fn peer_cred(&self) -> Result<UCred> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read(&mut self, buf: &mut [u8])` to obtain `Result<usize>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_buf(&mut self, buf: BorrowedCursor<'_, u8>)` to obtain `Result<()>`.
  pub fn read_buf(&mut self, buf: BorrowedCursor<'_, u8>) -> Result<()> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Returns the read timeout of this socket.
  pub fn read_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize> { unimplemented!() }

  /// Receives data and ancillary data from socket.
  pub fn recv_vectored_with_ancillary( &self, bufs: &mut [IoSliceMut<'_>], ancillary: &mut SocketAncillary<'_>, ) -> Result<usize> { unimplemented!() }

  /// Sends data and ancillary data on the socket.
  pub fn send_vectored_with_ancillary( &self, bufs: &[IoSlice<'_>], ancillary: &mut SocketAncillary<'_>, ) -> Result<usize> { unimplemented!() }

  /// Set the id of the socket for network filtering purpose
  pub fn set_mark(&self, mark: u32) -> Result<()> { unimplemented!() }

  /// Moves the socket into or out of nonblocking mode.
  pub fn set_nonblocking(&self, nonblocking: bool) -> Result<()> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::set_passcred(&self, passcred: bool)` to obtain `Result<()>`.
  pub fn set_passcred(&self, passcred: bool) -> Result<()> { unimplemented!() }

  /// Sets the read timeout for the socket.
  pub fn set_read_timeout(&self, timeout: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Sets the write timeout for the socket.
  pub fn set_write_timeout(&self, timeout: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Shuts down the read, write, or both halves of this connection.
  pub fn shutdown(&self, how: Shutdown) -> Result<()> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Returns the value of the SO_ERROR option.
  pub fn take_error(&self) -> Result<Option<Error>> { unimplemented!() }

  /// Creates a new independently owned handle to the underlying socket.
  pub fn try_clone(&self) -> Result<UnixStream> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::write(&mut self, buf: &[u8])` to obtain `Result<usize>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the write timeout of this socket.
  pub fn write_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

  /// Use `std::os::unix::net::UnixStream::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize> { unimplemented!() }

}
