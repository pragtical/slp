use std::os::fd::AsRawFd;

/// A trait to extract the raw file descriptor from an underlying object.
impl AsRawFd {

  /// Extracts the raw file descriptor.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

}
