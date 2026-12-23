/**
 * The `AesDerivedKeyParams` dictionary of the Web Crypto API represents the object that should be passed as the `derivedKeyType` parameter into `SubtleCrypto.deriveKey()`, when deriving an AES key: that is, when the algorithm is identified as any of AES-CBC, AES-CTR, AES-GCM, or AES-KW.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/AesDerivedKeyParams)
 */
declare class AesDerivedKeyParams extends Algorithm {

  /**
   * A `Number` — the length in bits of the key to generate. This must be one of: 128, 192, or 256.
   */
  length: number;
}
