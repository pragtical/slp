use std::os::windows::io::StdioExt;

/// Sets the stdio console handle to handle, or NULL if it is None. The old handle, if any, will not be closed, i.e. it is leaked because console handles are shared global resources.
impl StdioExt {

  /// Sets the stdio console handle to replace_with. The previous handle is returned, or None if it was NULL.
  pub fn replace_handle( &mut self, replace_with: T, ) -> Result<Option<BorrowedHandle<'static>>> { unimplemented!() }

  /// Sets the stdio console handle to handle, or NULL if it is None. The old handle, if any, will not be closed, i.e. it is leaked because console handles are shared global resources.
  pub fn set_handle(&mut self, handle: Option<T>) -> Result<()> { unimplemented!() }

  /// Sets the stdio console handle to NULL and returns the old one
  pub fn take_handle(&mut self) -> Result<Option<BorrowedHandle<'static>>> { unimplemented!() }

}
