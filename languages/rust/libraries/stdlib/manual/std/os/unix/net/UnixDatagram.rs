use std::os::unix::net::UnixDatagram;

/// A Unix datagram socket.
impl UnixDatagram {

  /// Use `std::os::unix::net::UnixDatagram::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Creates a Unix datagram socket bound to the given path.
  pub fn bind(path: P) -> Result<UnixDatagram> { unimplemented!() }

  /// Creates a Unix datagram socket bound to an address.
  pub fn bind_addr(socket_addr: &SocketAddr) -> Result<UnixDatagram> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Connects the socket to the specified path address.
  pub fn connect(&self, path: P) -> Result<()> { unimplemented!() }

  /// Connects the socket to an address.
  pub fn connect_addr(&self, socket_addr: &SocketAddr) -> Result<()> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::from(owned: OwnedFd)` to obtain `Self`.
  pub fn from(owned: OwnedFd) -> Self { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::from_raw_fd(fd: RawFd)` to obtain `UnixDatagram`.
  pub fn from_raw_fd(fd: RawFd) -> UnixDatagram { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Returns the address of this socket.
  pub fn local_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Creates an unnamed pair of connected sockets.
  pub fn pair() -> Result<(UnixDatagram, UnixDatagram)> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::passcred(&self)` to obtain `Result<bool>`.
  pub fn passcred(&self) -> Result<bool> { unimplemented!() }

  /// Receives data on the socket from the remote address to which it is connected, without removing that data from the queue. On success, returns the number of bytes peeked.
  pub fn peek(&self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Receives a single datagram message on the socket, without removing it from the queue. On success, returns the number of bytes read and the origin.
  pub fn peek_from(&self, buf: &mut [u8]) -> Result<(usize, SocketAddr)> { unimplemented!() }

  /// Returns the address of this socket’s peer.
  pub fn peer_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Returns the read timeout of this socket.
  pub fn read_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

  /// Receives data from the socket.
  pub fn recv(&self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Receives data from the socket.
  pub fn recv_from(&self, buf: &mut [u8]) -> Result<(usize, SocketAddr)> { unimplemented!() }

  /// Receives data and ancillary data from socket.
  pub fn recv_vectored_with_ancillary( &self, bufs: &mut [IoSliceMut<'_>], ancillary: &mut SocketAncillary<'_>, ) -> Result<(usize, bool)> { unimplemented!() }

  /// Receives data and ancillary data from socket.
  pub fn recv_vectored_with_ancillary_from( &self, bufs: &mut [IoSliceMut<'_>], ancillary: &mut SocketAncillary<'_>, ) -> Result<(usize, bool, SocketAddr)> { unimplemented!() }

  /// Sends data on the socket to the socket’s peer.
  pub fn send(&self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Sends data on the socket to the specified address.
  pub fn send_to(&self, buf: &[u8], path: P) -> Result<usize> { unimplemented!() }

  /// Sends data on the socket to the specified SocketAddr.
  pub fn send_to_addr( &self, buf: &[u8], socket_addr: &SocketAddr, ) -> Result<usize> { unimplemented!() }

  /// Sends data and ancillary data on the socket.
  pub fn send_vectored_with_ancillary( &self, bufs: &[IoSlice<'_>], ancillary: &mut SocketAncillary<'_>, ) -> Result<usize> { unimplemented!() }

  /// Sends data and ancillary data on the socket to the specified address.
  pub fn send_vectored_with_ancillary_to( &self, bufs: &[IoSlice<'_>], ancillary: &mut SocketAncillary<'_>, path: P, ) -> Result<usize> { unimplemented!() }

  /// Set the id of the socket for network filtering purpose
  pub fn set_mark(&self, mark: u32) -> Result<()> { unimplemented!() }

  /// Moves the socket into or out of nonblocking mode.
  pub fn set_nonblocking(&self, nonblocking: bool) -> Result<()> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::set_passcred(&self, passcred: bool)` to obtain `Result<()>`.
  pub fn set_passcred(&self, passcred: bool) -> Result<()> { unimplemented!() }

  /// Sets the read timeout for the socket.
  pub fn set_read_timeout(&self, timeout: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Sets the write timeout for the socket.
  pub fn set_write_timeout(&self, timeout: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Shut down the read, write, or both halves of this connection.
  pub fn shutdown(&self, how: Shutdown) -> Result<()> { unimplemented!() }

  /// Returns the value of the SO_ERROR option.
  pub fn take_error(&self) -> Result<Option<Error>> { unimplemented!() }

  /// Creates a new independently owned handle to the underlying socket.
  pub fn try_clone(&self) -> Result<UnixDatagram> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixDatagram::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a Unix Datagram socket which is not bound to any address.
  pub fn unbound() -> Result<UnixDatagram> { unimplemented!() }

  /// Returns the write timeout of this socket.
  pub fn write_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

}
