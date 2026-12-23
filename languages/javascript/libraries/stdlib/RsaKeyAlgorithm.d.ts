/**
 * Extends `KeyAlgorithm` with rsa key algorithm behavior. Members include `modulusLength` and `publicExponent`.
 */
declare class RsaKeyAlgorithm extends KeyAlgorithm {

  /**
   * A `Number`. The length in bits of the RSA modulus. This should be at least 2048: see for example see SP 800-131A Rev. 2. Some organizations are now recommending that it should be 4096.
   */
  modulusLength: number;

  /**
   * A `Uint8Array`. The public exponent. Unless you have a good reason to use something else, specify 65537 here (`[0x01, 0x00, 0x01]`).
   */
  publicExponent: BigInteger;
}
