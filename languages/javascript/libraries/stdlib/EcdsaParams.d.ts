/**
 * The `EcdsaParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.sign()` or `SubtleCrypto.verify()` when using the ECDSA algorithm.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/EcdsaParams)
 */
declare class EcdsaParams extends Algorithm {

  /**
   * Required hash for `EcdsaParams`. Pass to `SubtleCrypto.sign()` and `SubtleCrypto.verify()`.
   */
  hash: HashAlgorithmIdentifier;
}
