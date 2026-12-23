use std::os::unix::net::SocketAddr;

/// An address associated with a Unix socket.
impl SocketAddr {

  /// Use `std::os::unix::net::SocketAddr::as_abstract_name(&self)` to obtain `Option<&[u8]>`.
  pub fn as_abstract_name(&self) -> Option<&[u8]> { unimplemented!() }

  /// Returns the contents of this address if it is a pathname address.
  pub fn as_pathname(&self) -> Option<&Path> { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::from_abstract_name(name: N)` to obtain `Result<Self>where N: AsRef<[u8]>,`.
  pub fn from_abstract_name(name: N) -> Result<Self>where N: AsRef<[u8]>, { unimplemented!() }

  /// Constructs a SockAddr with the family AF_UNIX and the provided path.
  pub fn from_pathname(path: P) -> Result<SocketAddr>where P: AsRef<Path>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the address is unnamed.
  pub fn is_unnamed(&self) -> bool { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::unix::net::SocketAddr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
