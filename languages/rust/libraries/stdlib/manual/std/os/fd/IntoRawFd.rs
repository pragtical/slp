use std::os::fd::IntoRawFd;

/// A trait to express the ability to consume an object and acquire ownership of its raw file descriptor.
impl IntoRawFd {

  /// Consumes this object, returning the raw underlying file descriptor.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

}
