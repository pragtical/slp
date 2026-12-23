/**
 * Extends `KeyAlgorithm` with aes key algorithm behavior. Pass to `SubtleCrypto.importKey()` and `SubtleCrypto.unwrapKey()`.
 */
declare class AesKeyAlgorithm extends KeyAlgorithm {

  /**
   * A `Number` — the length in bits of the key to generate. This must be one of: 128, 192, or 256.
   */
  length: number;
}
