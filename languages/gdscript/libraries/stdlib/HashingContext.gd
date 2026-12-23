## Provides functionality for computing cryptographic hashes chunk by chunk.
class HashingContext extends RefCounted:

  ## Closes the current context, and return the computed hash.
  func finish() -> PackedByteArray: pass

  ## Starts a new hash computation of the given `type` (e.g. `HASH_SHA256` to start computation of an SHA-256).
  func start(type: int) -> int: pass

  ## Updates the computation with the given `chunk` of data.
  func update(chunk: PackedByteArray) -> int: pass

  ## Hashing algorithm: MD5.
  const HASH_MD5 = 0

  ## Hashing algorithm: SHA-1.
  const HASH_SHA1 = 1

  ## Hashing algorithm: SHA-256.
  const HASH_SHA256 = 2
