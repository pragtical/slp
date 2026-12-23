/**
 * The `RsaOaepParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.encrypt()`, `SubtleCrypto.decrypt()`, `SubtleCrypto.wrapKey()`, or `SubtleCrypto.unwrapKey()`, when using the RSA_OAEP algorithm.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RsaOaepParams)
 */
declare class RsaOaepParams extends Algorithm {

  /**
   * An `ArrayBuffer`, a `TypedArray`, or a `DataView` — an array of bytes that does not itself need to be encrypted but which should be bound to the ciphertext. A digest of the label is part of the input to the encryption operation.
   */
  label: BufferSource;
}
