use std::os::unix::net::SocketAncillary;

/// A Unix socket Ancillary data struct.
impl SocketAncillary {

  /// Add credentials to the ancillary data.
  pub fn add_creds(&mut self, creds: &[SocketCred]) -> bool { unimplemented!() }

  /// Add file descriptors to the ancillary data.
  pub fn add_fds(&mut self, fds: &[RawFd]) -> bool { unimplemented!() }

  /// Use `std::os::unix::net::SocketAncillary::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::unix::net::SocketAncillary::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the capacity of the buffer.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Clears the ancillary data, removing all values.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::os::unix::net::SocketAncillary::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the ancillary data is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns the number of used bytes.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns the iterator of the control messages.
  pub fn messages(&self) -> Messages<'_> ⓘ { unimplemented!() }

  /// Creates an ancillary data with the given buffer.
  pub fn new(buffer: &'a mut [u8]) -> Self { unimplemented!() }

  /// Is true if during a recv operation the ancillary was truncated.
  pub fn truncated(&self) -> bool { unimplemented!() }

  /// Use `std::os::unix::net::SocketAncillary::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::unix::net::SocketAncillary::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::unix::net::SocketAncillary::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
