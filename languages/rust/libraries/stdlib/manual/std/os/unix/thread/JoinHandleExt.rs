use std::os::unix::thread::JoinHandleExt;

/// Unix-specific extensions to JoinHandle.
impl JoinHandleExt {

  /// Extracts the raw pthread_t without taking ownership
  pub fn as_pthread_t(&self) -> RawPthread { unimplemented!() }

  /// Consumes the thread, returning the raw pthread_t
  pub fn into_pthread_t(self) -> RawPthread { unimplemented!() }

}
