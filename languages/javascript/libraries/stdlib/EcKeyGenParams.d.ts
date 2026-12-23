/**
 * The `EcKeyGenParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.generateKey()`, when generating any elliptic-curve-based key pair: that is, when the algorithm is identified as either of ECDSA or ECDH.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/EcKeyGenParams)
 */
declare class EcKeyGenParams extends Algorithm {

  /**
   * Required named curve for `EcKeyGenParams`. Pass to `SubtleCrypto.generateKey()`.
   */
  namedCurve: NamedCurve;
}
