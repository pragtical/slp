use std::os::windows::io::IntoRawHandle;

/// A trait to express the ability to consume an object and acquire ownership of its raw HANDLE.
impl IntoRawHandle {

  /// Consumes this object, returning the raw underlying handle.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

}
