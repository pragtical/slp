## Provides access to AES encryption/decryption of raw data.
class AESContext extends RefCounted:

  ## Close this AES context so it can be started again. See `start`.
  func finish() -> void: pass

  ## Returns an empty `PackedByteArray`.
  func get_iv_state() -> PackedByteArray: pass

  ## Start the AES context in the given `mode`. A `key` of either 16 or 32 bytes must always be provided, while an `iv` (initialization vector) of exactly 16 bytes, is only needed when `mode` is either `MODE_CBC_ENCRYPT` or `MODE_CBC_DECRYPT`.
  func start(mode: int, key: PackedByteArray, iv: PackedByteArray = PackedByteArray()) -> int: pass

  ## Run the desired operation for this AES context. Will return a `PackedByteArray` containing the result of encrypting (or decrypting) the given `src`. See `start` for mode of operation.
  func update(src: PackedByteArray) -> PackedByteArray: pass

  ## AES electronic codebook encryption mode.
  const MODE_ECB_ENCRYPT = 0

  ## AES electronic codebook decryption mode.
  const MODE_ECB_DECRYPT = 1

  ## AES cipher block chaining encryption mode.
  const MODE_CBC_ENCRYPT = 2

  ## AES cipher block chaining decryption mode.
  const MODE_CBC_DECRYPT = 3

  ## Maximum value for the mode enum.
  const MODE_MAX = 4
