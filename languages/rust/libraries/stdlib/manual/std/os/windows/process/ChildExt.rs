use std::os::windows::process::ChildExt;

/// Extracts the main thread raw handle, without taking ownership
impl ChildExt {

  /// Extracts the main thread raw handle, without taking ownership
  pub fn main_thread_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

}
