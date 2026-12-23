/**
 * The `AesCbcParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.encrypt()`, `SubtleCrypto.decrypt()`, `SubtleCrypto.wrapKey()`, or `SubtleCrypto.unwrapKey()`, when using the AES-CBC algorithm.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/AesCbcParams)
 */
declare class AesCbcParams extends Algorithm {

  /**
   * An `ArrayBuffer`, a `TypedArray`, or a `DataView`. The initialization vector. Must be 16 bytes, unpredictable, and preferably cryptographically random. However, it need not be secret (for example, it may be transmitted unencrypted along with the ciphertext).
   */
  iv: BufferSource;
}
