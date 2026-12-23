use std::os::windows::io::IntoRawSocket;

/// A trait to express the ability to consume an object and acquire ownership of its raw SOCKET.
impl IntoRawSocket {

  /// Consumes this object, returning the raw underlying socket.
  pub fn into_raw_socket(self) -> RawSocket { unimplemented!() }

}
