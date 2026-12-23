import sha3

/**
 * Keccak hash manipulation class.
 */
class Keccak {

  /**
   * Import `sha3` and use `sha3.buffer_index`.
   */
  var buffer_index

  /**
   * Import `sha3` and use `instance.Keccak(bits, padding, length)`.
   * @param number bits: Capacity
   * @param number padding: Padding value - 1 for Keccak, 6 for SHA3 and 31 for SHAKE
   * @param number? length: Optional length of the output hash in bits. If not given bits is taken as default.
   * @constructor
   */
  Keccak(bits, padding, length) {}

  /**
   * Initializes the hash functionality and prepares it for a new round.
   *
   * @returns self
   */
  init() {}

  /**
   * Update the hash with additional message data.
   *
   * @param string|bytes message
   * @returns self
   */
  update(message) {}

  /**
   * Finalize the hash with additional message data and returns
   * the message digest.
   *
   * @param string|bytes message
   * @returns bytes
   */
  digest(message) {}

  /**
   * All-in-one method to initialize a new round, update the
   * message and generate the final hash digest.
   *
   * @param string|bytes message
   * @returns string
   */
  hash(message) {}

}

/**
 * Returns the Keccak-224 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def keccak_224(message) {}

/**
 * Returns the Keccak-256 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def keccak_256(message) {}

/**
 * Returns the Keccak-384 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def keccak_384(message) {}

/**
 * Returns the Keccak-512 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def keccak_512(message) {}

/**
 * Returns the SHA3-224 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def sha3_224(message) {}

/**
 * Returns the SHA3-256 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def sha3_256(message) {}

/**
 * Returns the SHA3-384 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def sha3_384(message) {}

/**
 * Returns the SHA3-512 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes message
 * @returns string
 */
def sha3_512(message) {}

/**
 * Returns the SHAKE-128 cryptographic hash of the given string or bytes computed to the given length.
 *
 * @param number length
 * @param string|bytes message
 * @returns string
 */
def shake128(length, message) {}

/**
 * Returns the SHAKE-256 cryptographic hash of the given string or bytes computed to the given length.
 *
 * @param number length
 * @param string|bytes message
 * @returns string
 */
def shake256(length, message) {}
