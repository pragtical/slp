/**
 * The `RsaPssParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.sign()` or `SubtleCrypto.verify()`, when using the RSA-PSS algorithm.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RsaPssParams)
 */
declare class RsaPssParams extends Algorithm {

  /**
   * A `long` integer representing the length of the random salt to use, in bytes.
   */
  saltLength: number;
}
