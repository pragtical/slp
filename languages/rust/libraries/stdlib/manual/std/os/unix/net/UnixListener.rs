use std::os::unix::net::UnixListener;

/// A structure representing a Unix domain socket server.
impl UnixListener {

  /// Accepts a new incoming connection to this listener.
  pub fn accept(&self) -> Result<(UnixStream, SocketAddr)> { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Creates a new UnixListener bound to the specified socket.
  pub fn bind(path: P) -> Result<UnixListener> { unimplemented!() }

  /// Creates a new UnixListener bound to the specified socket address.
  pub fn bind_addr(socket_addr: &SocketAddr) -> Result<UnixListener> { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::from(fd: OwnedFd)` to obtain `UnixListener`.
  pub fn from(fd: OwnedFd) -> UnixListener { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::from_raw_fd(fd: RawFd)` to obtain `UnixListener`.
  pub fn from_raw_fd(fd: RawFd) -> UnixListener { unimplemented!() }

  /// Returns an iterator over incoming connections.
  pub fn incoming(&self) -> Incoming<'_> ⓘ { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::into_iter(self)` to obtain `Incoming<'a> ⓘ`.
  pub fn into_iter(self) -> Incoming<'a> ⓘ { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Returns the local socket address of this listener.
  pub fn local_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Moves the socket into or out of nonblocking mode.
  pub fn set_nonblocking(&self, nonblocking: bool) -> Result<()> { unimplemented!() }

  /// Returns the value of the SO_ERROR option.
  pub fn take_error(&self) -> Result<Option<Error>> { unimplemented!() }

  /// Creates a new independently owned handle to the underlying socket.
  pub fn try_clone(&self) -> Result<UnixListener> { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::unix::net::UnixListener::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
