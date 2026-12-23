## Used to create an HMAC for a message using a key.
class HMACContext extends RefCounted:

  ## Returns the resulting HMAC. If the HMAC failed, an empty `PackedByteArray` is returned.
  func finish() -> PackedByteArray: pass

  ## Initializes the HMACContext. This method cannot be called again on the same HMACContext until `finish` has been called.
  func start(hash_type: int, key: PackedByteArray) -> int: pass

  ## Updates the message to be HMACed. This can be called multiple times before `finish` is called to append `data` to the message, but cannot be called until `start` has been called.
  func update(data: PackedByteArray) -> int: pass
