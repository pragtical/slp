use std::os::unix::net::SocketCred;

/// Unix credential.
impl SocketCred {

  /// Use `std::os::unix::net::SocketCred::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets the current GID.
  pub fn get_gid(&self) -> gid_t { unimplemented!() }

  /// Gets the current PID.
  pub fn get_pid(&self) -> pid_t { unimplemented!() }

  /// Gets the current UID.
  pub fn get_uid(&self) -> uid_t { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a Unix credential struct.
  pub fn new() -> SocketCred { unimplemented!() }

  /// Set the GID.
  pub fn set_gid(&mut self, gid: gid_t) -> () { unimplemented!() }

  /// Set the PID.
  pub fn set_pid(&mut self, pid: pid_t) -> () { unimplemented!() }

  /// Set the UID.
  pub fn set_uid(&mut self, uid: uid_t) -> () { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::unix::net::SocketCred::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
