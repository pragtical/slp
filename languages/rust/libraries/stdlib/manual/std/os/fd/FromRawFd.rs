use std::os::fd::FromRawFd;

/// A trait to express the ability to construct an object from a raw file descriptor.
impl FromRawFd {

  /// Constructs a new instance of Self from the given raw file descriptor.
  pub fn from_raw_fd(fd: RawFd) -> Self { unimplemented!() }

}
