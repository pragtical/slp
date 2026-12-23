use std::net::TcpListener;

/// A TCP socket server, listening for connections.
impl TcpListener {

  /// Accept a new incoming connection from this listener.
  pub fn accept(&self) -> Result<(TcpStream, SocketAddr)> { unimplemented!() }

  /// Use `std::net::TcpListener::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::net::TcpListener::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::net::TcpListener::as_raw_socket(&self)` to obtain `RawSocket`.
  pub fn as_raw_socket(&self) -> RawSocket { unimplemented!() }

  /// Use `std::net::TcpListener::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Creates a new TcpListener which will be bound to the specified address.
  pub fn bind(addr: A) -> Result<TcpListener> { unimplemented!() }

  /// Use `std::net::TcpListener::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::TcpListener::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::TcpListener::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::net::TcpListener::from(owned_fd: OwnedFd)` to obtain `Self`.
  pub fn from(owned_fd: OwnedFd) -> Self { unimplemented!() }

  /// Use `std::net::TcpListener::from_raw_fd(fd: RawFd)` to obtain `TcpListener`.
  pub fn from_raw_fd(fd: RawFd) -> TcpListener { unimplemented!() }

  /// Use `std::net::TcpListener::from_raw_socket(sock: RawSocket)` to obtain `TcpListener`.
  pub fn from_raw_socket(sock: RawSocket) -> TcpListener { unimplemented!() }

  /// Returns an iterator over the connections being received on this listener.
  pub fn incoming(&self) -> Incoming<'_> ⓘ { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Turn this into an iterator over the connections being received on this listener.
  pub fn into_incoming(self) -> IntoIncoming ⓘ { unimplemented!() }

  /// Use `std::net::TcpListener::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::net::TcpListener::into_raw_socket(self)` to obtain `RawSocket`.
  pub fn into_raw_socket(self) -> RawSocket { unimplemented!() }

  /// Returns the local socket address of this listener.
  pub fn local_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Gets the value of the SO_ERROR option on this socket.
  pub fn only_v6(&self) -> Result<bool> { unimplemented!() }

  /// Moves this TCP stream into or out of nonblocking mode.
  pub fn set_nonblocking(&self, nonblocking: bool) -> Result<()> { unimplemented!() }

  /// Gets the value of the SO_ERROR option on this socket.
  pub fn set_only_v6(&self, only_v6: bool) -> Result<()> { unimplemented!() }

  /// Sets the value for the IP_TTL option on this socket.
  pub fn set_ttl(&self, ttl: u32) -> Result<()> { unimplemented!() }

  /// Gets the value of the SO_ERROR option on this socket.
  pub fn take_error(&self) -> Result<Option<Error>> { unimplemented!() }

  /// Creates a new independently owned handle to the underlying socket.
  pub fn try_clone(&self) -> Result<TcpListener> { unimplemented!() }

  /// Use `std::net::TcpListener::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::TcpListener::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Gets the value of the IP_TTL option for this socket.
  pub fn ttl(&self) -> Result<u32> { unimplemented!() }

  /// Use `std::net::TcpListener::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
