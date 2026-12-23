/**
 * The `EcdhKeyDeriveParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.deriveKey()` and `SubtleCrypto.deriveBits()`, when using the ECDH or X25519 algorithms.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/EcdhKeyDeriveParams)
 */
declare class EcdhKeyDeriveParams extends Algorithm {

  /**
   * A `CryptoKey` object representing the public key of the other entity.
   */
  public: CryptoKey;
}
