use std::net::UdpSocket;

/// A UDP socket.
impl UdpSocket {

  /// Use `std::net::UdpSocket::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::net::UdpSocket::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::net::UdpSocket::as_raw_socket(&self)` to obtain `RawSocket`.
  pub fn as_raw_socket(&self) -> RawSocket { unimplemented!() }

  /// Use `std::net::UdpSocket::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Creates a UDP socket from the given address.
  pub fn bind(addr: A) -> Result<UdpSocket> { unimplemented!() }

  /// Use `std::net::UdpSocket::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::UdpSocket::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Gets the value of the SO_BROADCAST option for this socket.
  pub fn broadcast(&self) -> Result<bool> { unimplemented!() }

  /// Connects this UDP socket to a remote address, allowing the send and recv syscalls to be used to send data and also applies filters to only receive data from the specified address.
  pub fn connect(&self, addr: A) -> Result<()> { unimplemented!() }

  /// Use `std::net::UdpSocket::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::net::UdpSocket::from(owned_fd: OwnedFd)` to obtain `Self`.
  pub fn from(owned_fd: OwnedFd) -> Self { unimplemented!() }

  /// Use `std::net::UdpSocket::from_raw_fd(fd: RawFd)` to obtain `UdpSocket`.
  pub fn from_raw_fd(fd: RawFd) -> UdpSocket { unimplemented!() }

  /// Use `std::net::UdpSocket::from_raw_socket(sock: RawSocket)` to obtain `UdpSocket`.
  pub fn from_raw_socket(sock: RawSocket) -> UdpSocket { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::net::UdpSocket::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::net::UdpSocket::into_raw_socket(self)` to obtain `RawSocket`.
  pub fn into_raw_socket(self) -> RawSocket { unimplemented!() }

  /// Executes an operation of the IP_ADD_MEMBERSHIP type.
  pub fn join_multicast_v4( &self, multiaddr: &Ipv4Addr, interface: &Ipv4Addr, ) -> Result<()> { unimplemented!() }

  /// Executes an operation of the IPV6_ADD_MEMBERSHIP type.
  pub fn join_multicast_v6( &self, multiaddr: &Ipv6Addr, interface: u32, ) -> Result<()> { unimplemented!() }

  /// Executes an operation of the IP_DROP_MEMBERSHIP type.
  pub fn leave_multicast_v4( &self, multiaddr: &Ipv4Addr, interface: &Ipv4Addr, ) -> Result<()> { unimplemented!() }

  /// Executes an operation of the IPV6_DROP_MEMBERSHIP type.
  pub fn leave_multicast_v6( &self, multiaddr: &Ipv6Addr, interface: u32, ) -> Result<()> { unimplemented!() }

  /// Returns the socket address that this socket was created from.
  pub fn local_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Gets the value of the IP_MULTICAST_LOOP option for this socket.
  pub fn multicast_loop_v4(&self) -> Result<bool> { unimplemented!() }

  /// Gets the value of the IPV6_MULTICAST_LOOP option for this socket.
  pub fn multicast_loop_v6(&self) -> Result<bool> { unimplemented!() }

  /// Gets the value of the IP_MULTICAST_TTL option for this socket.
  pub fn multicast_ttl_v4(&self) -> Result<u32> { unimplemented!() }

  /// Receives single datagram on the socket from the remote address to which it is connected, without removing the message from input queue. On success, returns the number of bytes peeked.
  pub fn peek(&self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Receives a single datagram message on the socket, without removing it from the queue. On success, returns the number of bytes read and the origin.
  pub fn peek_from(&self, buf: &mut [u8]) -> Result<(usize, SocketAddr)> { unimplemented!() }

  /// Returns the socket address of the remote peer this socket was connected to.
  pub fn peer_addr(&self) -> Result<SocketAddr> { unimplemented!() }

  /// Returns the read timeout of this socket.
  pub fn read_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

  /// Receives a single datagram message on the socket from the remote address to which it is connected. On success, returns the number of bytes read.
  pub fn recv(&self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Receives a single datagram message on the socket. On success, returns the number of bytes read and the origin.
  pub fn recv_from(&self, buf: &mut [u8]) -> Result<(usize, SocketAddr)> { unimplemented!() }

  /// Sends data on the socket to the remote address to which it is connected. On success, returns the number of bytes written. Note that the operating system may refuse buffers larger than 65507. However, partial writes are not possible until buffer sizes above i32::MAX.
  pub fn send(&self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Sends data on the socket to the given address. On success, returns the number of bytes written. Note that the operating system may refuse buffers larger than 65507. However, partial writes are not possible until buffer sizes above i32::MAX.
  pub fn send_to(&self, buf: &[u8], addr: A) -> Result<usize> { unimplemented!() }

  /// Sets the value of the SO_BROADCAST option for this socket.
  pub fn set_broadcast(&self, broadcast: bool) -> Result<()> { unimplemented!() }

  /// Sets the value of the IP_MULTICAST_LOOP option for this socket.
  pub fn set_multicast_loop_v4(&self, multicast_loop_v4: bool) -> Result<()> { unimplemented!() }

  /// Sets the value of the IPV6_MULTICAST_LOOP option for this socket.
  pub fn set_multicast_loop_v6(&self, multicast_loop_v6: bool) -> Result<()> { unimplemented!() }

  /// Sets the value of the IP_MULTICAST_TTL option for this socket.
  pub fn set_multicast_ttl_v4(&self, multicast_ttl_v4: u32) -> Result<()> { unimplemented!() }

  /// Moves this UDP socket into or out of nonblocking mode.
  pub fn set_nonblocking(&self, nonblocking: bool) -> Result<()> { unimplemented!() }

  /// Sets the read timeout to the timeout specified.
  pub fn set_read_timeout(&self, dur: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Sets the value for the IP_TTL option on this socket.
  pub fn set_ttl(&self, ttl: u32) -> Result<()> { unimplemented!() }

  /// Sets the write timeout to the timeout specified.
  pub fn set_write_timeout(&self, dur: Option<Duration>) -> Result<()> { unimplemented!() }

  /// Gets the value of the SO_ERROR option on this socket.
  pub fn take_error(&self) -> Result<Option<Error>> { unimplemented!() }

  /// Creates a new independently owned handle to the underlying socket.
  pub fn try_clone(&self) -> Result<UdpSocket> { unimplemented!() }

  /// Use `std::net::UdpSocket::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::UdpSocket::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Gets the value of the IP_TTL option for this socket.
  pub fn ttl(&self) -> Result<u32> { unimplemented!() }

  /// Use `std::net::UdpSocket::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the write timeout of this socket.
  pub fn write_timeout(&self) -> Result<Option<Duration>> { unimplemented!() }

}
