/**
 * The `EcKeyImportParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.importKey()` or `SubtleCrypto.unwrapKey()`, when generating any elliptic-curve-based key pair: that is, when the algorithm is identified as either of ECDSA or ECDH.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/EcKeyImportParams)
 */
declare class EcKeyImportParams extends Algorithm {

  /**
   * Required named curve for `EcKeyImportParams`. Pass to `SubtleCrypto.importKey()` and `SubtleCrypto.unwrapKey()`.
   */
  namedCurve: NamedCurve;
}
