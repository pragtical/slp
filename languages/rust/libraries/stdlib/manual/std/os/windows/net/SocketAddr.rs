use std::os::windows::net::SocketAddr;

/// Returns the contents of this address if it is a pathname address.
impl SocketAddr {

  /// Returns the contents of this address if it is a pathname address.
  pub fn as_pathname(&self) -> Option<&Path> { unimplemented!() }

  /// Use `std::os::windows::net::SocketAddr::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::windows::net::SocketAddr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::windows::net::SocketAddr::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Constructs a SockAddr with the family AF_UNIX and the provided path.
  pub fn from_pathname(path: P) -> Result<SocketAddr>where P: AsRef<Path>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the address is unnamed.
  pub fn is_unnamed(&self) -> bool { unimplemented!() }

  /// Use `std::os::windows::net::SocketAddr::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::windows::net::SocketAddr::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::windows::net::SocketAddr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
