## Provide the byte transfer operations for a custom `StreamPeer` implementation.
class StreamPeerExtension extends StreamPeer:

  ## Required implementation of `StreamPeer.get_available_bytes()`. Returns the number of bytes this `StreamPeer` has available.
  func _get_available_bytes() -> int: pass

  ## Override for `StreamPeer.get_data()`. Returns a chunk data with the received bytes, as an `Array` containing two elements: an `Error` constant and a `PackedByteArray`. `bytes` is the number of bytes to be received. If not enough bytes are available, the function will block until the desired amount is received.
  func _get_data(r_buffer: uint8_t*, r_bytes: int, r_received: int32_t*) -> int: pass

  ## Override for `StreamPeer.get_partial_data()`. Returns a chunk data with the received bytes, as an `Array` containing two elements: an `Error` constant and a `PackedByteArray`. `bytes` is the number of bytes to be received. If not enough bytes are available, the function will return how many were actually received.
  func _get_partial_data(r_buffer: uint8_t*, r_bytes: int, r_received: int32_t*) -> int: pass

  ## Override for `StreamPeer.put_data()`. Sends a chunk of data through the connection, blocking if necessary until the data is done sending. This function returns an `Error` code.
  func _put_data(data: const uint8_t*, bytes: int, r_sent: int32_t*) -> int: pass

  ## Override for `StreamPeer.put_partial_data()`. Sends a chunk of data through the connection. If all the data could not be sent at once, only part of it will. This function returns two values, an `Error` code and an integer, describing how much data was actually sent.
  func _put_partial_data(data: const uint8_t*, bytes: int, r_sent: int32_t*) -> int: pass
