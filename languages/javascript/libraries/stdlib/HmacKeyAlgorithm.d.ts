/**
 * Extends `KeyAlgorithm` with hmac key algorithm behavior. Members include `hash` and `length`.
 */
declare class HmacKeyAlgorithm extends KeyAlgorithm {

  /**
   * Required hash for `HmacKeyAlgorithm`. Supply the field as `hash: KeyAlgorithm`.
   */
  hash: KeyAlgorithm;

  /**
   * A `Number` — the length in bits of the key. If this is omitted, the length of the key is equal to the block size of the hash function you have chosen. Unless you have a good reason to use a different length, omit this property and use the default.
   */
  length: number;
}
