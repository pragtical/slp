use std::os::fd::RawFd;

/// Raw file descriptors.
impl RawFd {

  /// Use `std::os::fd::RawFd::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::os::fd::RawFd::from_raw_fd(fd: RawFd)` to obtain `RawFd`.
  pub fn from_raw_fd(fd: RawFd) -> RawFd { unimplemented!() }

  /// Use `std::os::fd::RawFd::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

}
