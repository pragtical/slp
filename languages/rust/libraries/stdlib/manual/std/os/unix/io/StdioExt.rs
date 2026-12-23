use std::os::unix::io::StdioExt;

/// Redirects the stdio file descriptor to point to the file description underpinning fd.
impl StdioExt {

  /// Redirects the stdio file descriptor and returns a new OwnedFd backed by the previous file description.
  pub fn replace_fd(&mut self, replace_with: T) -> Result<OwnedFd> { unimplemented!() }

  /// Redirects the stdio file descriptor to point to the file description underpinning fd.
  pub fn set_fd(&mut self, fd: T) -> Result<()> { unimplemented!() }

  /// Redirects the stdio file descriptor to the null device (/dev/null) and returns a new OwnedFd backed by the previous file description.
  pub fn take_fd(&mut self) -> Result<OwnedFd> { unimplemented!() }

}
