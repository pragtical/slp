/**
 * Extends `RsaKeyAlgorithm` with rsa hashed key algorithm behavior. Members include `hash`.
 */
declare class RsaHashedKeyAlgorithm extends RsaKeyAlgorithm {

  /**
   * Required hash for `RsaHashedKeyAlgorithm`. Supply the field as `hash: KeyAlgorithm`.
   */
  hash: KeyAlgorithm;
}
