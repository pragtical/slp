/**
 * The `HmacKeyGenParams` dictionary of the Web Crypto API represents the object that should be passed as the `algorithm` parameter into `SubtleCrypto.generateKey()`, when generating a key for the HMAC algorithm.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/HmacKeyGenParams)
 */
declare class HmacKeyGenParams extends Algorithm {

  /**
   * Required hash for `HmacKeyGenParams`. Pass to `SubtleCrypto.generateKey()`.
   */
  hash: HashAlgorithmIdentifier;

  /**
   * A `Number` — the length in bits of the key. If this is omitted, the length of the key is equal to the block size of the hash function you have chosen. Unless you have a good reason to use a different length, omit this property and use the default.
   */
  length: number;
}
