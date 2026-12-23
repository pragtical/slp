use std::os::fd::AsFd;

/// A trait to borrow the file descriptor from an underlying object.
impl AsFd {

  /// Borrows the file descriptor.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

}
