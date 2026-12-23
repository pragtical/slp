use std::os::windows::io::AsHandle;

/// A trait to borrow the handle from an underlying object.
impl AsHandle {

  /// Borrows the handle.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

}
