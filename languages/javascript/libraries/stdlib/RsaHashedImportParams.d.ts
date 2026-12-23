/**
 * The `RsaHashedImportParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.importKey()` or `SubtleCrypto.unwrapKey()`, when importing any RSA-based key pair: that is, when the algorithm is identified as any of RSASSA-PKCS1-v1_5, RSA-PSS, or RSA-OAEP.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RsaHashedImportParams)
 */
declare class RsaHashedImportParams extends Algorithm {

  /**
   * Required hash for `RsaHashedImportParams`. Pass to `SubtleCrypto.importKey()` and `SubtleCrypto.unwrapKey()`.
   */
  hash: HashAlgorithmIdentifier;
}
