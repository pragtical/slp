use std::net::TcpStream;

/// A TCP stream between a local and a remote socket.
impl TcpStream {

  /// Use `std::net::TcpStream::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::net::TcpStream::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::net::TcpStream::as_raw_socket(&self)` to obtain `RawSocket`.
  pub fn as_raw_socket(&self) -> RawSocket { unimplemented!() }

  /// Use `std::net::TcpStream::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Use `std::net::TcpStream::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::TcpStream::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::TcpStream::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::TcpStream::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::TcpStream::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Opens a TCP connection to a remote host.
  pub fn connect(addr: A) -> Result<TcpStream> { unimplemented!() }

  /// Opens a TCP connection to a remote host with a timeout.
  pub fn connect_timeout( addr: &SocketAddr, timeout: Duration, ) -> Result<TcpStream> { unimplemented!() }

  /// Use `std::net::TcpStream::deferaccept(&self)` to obtain `Result<Duration>`.
  pub fn deferaccept(&self) -> Result<Duration> { unimplemented!() }

  /// Use `std::net::TcpStream::flush(&mut self)` to obtain `Result<()>`.
  pub fn flush(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::net::TcpStream::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::net::TcpStream::from(owned_fd: OwnedFd)` to obtain `Self`.
  pub fn from(owned_fd: OwnedFd) -> Self { unimplemented!() }

  /// Use `std::net::TcpStream::from_raw_fd(fd: RawFd)` to obtain `TcpStream ⓘ`.
  pub fn from_raw_fd(fd: RawFd) -> TcpStream ⓘ { unimplemented!() }

  /// Use `std::net::TcpStream::from_raw_socket(sock: RawSocket)` to obtain `TcpStream ⓘ`.
  pub fn from_raw_socket(sock: RawSocket) -> TcpStream ⓘ { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::net::TcpStream::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::net::TcpStream::into_raw_socket(self)` to obtain `RawSocket`.
  pub fn into_raw_socket(self) -> RawSocket { unimplemented!() }

  /// Use `std::net::TcpStream::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::net::TcpStream::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Gets the value of the SO_KEEPALIVE option on this socket.
  pub fn keepalive(&self) -> Result<bool> { unimplemented!() }

  /// Gets the value of the SO_LINGER option on this socket.
  pub fn linger(&self) -> Result<Option<Duration>> { unimplemented!() }

  /// Returns the socket address of the local half of this TCP connection.
  pub fn local_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Gets the value of the TCP_NODELAY option on this socket.
  pub fn nodelay(&self) -> Result<bool> { unimplemented!() }

  /// Receives data on the socket from the remote address to which it is connected, without removing that data from the queue. On success, returns the number of bytes peeked.
  pub fn peek(&self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Returns the socket address of the remote peer of this TCP connection.
  pub fn peer_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Use `std::net::TcpStream::quickack(&self)` to obtain `Result<bool>`.
  pub fn quickack(&self) -> Result<bool> { unimplemented!() }

  /// Use `std::net::TcpStream::read(&mut self, buf: &mut [u8])` to obtain `Result<usize>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::net::TcpStream::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::net::TcpStream::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::net::TcpStream::read_buf(&mut self, buf: BorrowedCursor<'_, u8>)` to obtain `Result<()>`.
  pub fn read_buf(&mut self, buf: BorrowedCursor<'_, u8>) -> Result<()> { unimplemented!() }

  /// Use `std::net::TcpStream::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::net::TcpStream::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::net::TcpStream::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Returns the read timeout of this socket.
  pub fn read_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

  /// Use `std::net::TcpStream::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::net::TcpStream::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::net::TcpStream::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize> { unimplemented!() }

  /// Use `std::net::TcpStream::set_deferaccept(&self, accept: Duration)` to obtain `Result<()>`.
  pub fn set_deferaccept(&self, accept: Duration) -> Result<()> { unimplemented!() }

  /// Sets the value of the SO_KEEPALIVE option on this socket.
  pub fn set_keepalive(&self, keepalive: bool) -> Result<()> { unimplemented!() }

  /// Sets the value of the SO_LINGER option on this socket.
  pub fn set_linger(&self, linger: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Sets the value of the TCP_NODELAY option on this socket.
  pub fn set_nodelay(&self, nodelay: bool) -> Result<()> { unimplemented!() }

  /// Moves this TCP stream into or out of nonblocking mode.
  pub fn set_nonblocking(&self, nonblocking: bool) -> Result<()> { unimplemented!() }

  /// Use `std::net::TcpStream::set_quickack(&self, quickack: bool)` to obtain `Result<()>`.
  pub fn set_quickack(&self, quickack: bool) -> Result<()> { unimplemented!() }

  /// Sets the read timeout to the timeout specified.
  pub fn set_read_timeout(&self, dur: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Sets the value for the IP_TTL option on this socket.
  pub fn set_ttl(&self, ttl: u32) -> Result<()> { unimplemented!() }

  /// Sets the write timeout to the timeout specified.
  pub fn set_write_timeout(&self, dur: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Shuts down the read, write, or both halves of this connection.
  pub fn shutdown(&self, how: Shutdown) -> Result<()> { unimplemented!() }

  /// Use `std::net::TcpStream::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Gets the value of the SO_ERROR option on this socket.
  pub fn take_error(&self) -> Result<Option<Error>> { unimplemented!() }

  /// Creates a new independently owned handle to the underlying socket.
  pub fn try_clone(&self) -> Result<TcpStream> { unimplemented!() }

  /// Use `std::net::TcpStream::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::TcpStream::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Gets the value of the IP_TTL option for this socket.
  pub fn ttl(&self) -> Result<u32> { unimplemented!() }

  /// Use `std::net::TcpStream::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::net::TcpStream::write(&mut self, buf: &[u8])` to obtain `Result<usize>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::net::TcpStream::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::net::TcpStream::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::net::TcpStream::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the write timeout of this socket.
  pub fn write_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

  /// Use `std::net::TcpStream::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize> { unimplemented!() }

}
