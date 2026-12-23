/**
 * JSON web key interface. Pass to `SubtleCrypto.importKey()`.
 */
declare class JsonWebKey {

  /**
   * Algorithm identifier in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  alg: string;

  /**
   * Curve name in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  crv: string;

  /**
   * Private scalar or exponent in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  d: string;

  /**
   * First factor CRT exponent in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  dp: string;

  /**
   * Second factor CRT exponent in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  dq: string;

  /**
   * Public exponent in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  e: string;

  /**
   * Extractability flag in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  ext: boolean;

  /**
   * Symmetric key material in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  k: string;

  /**
   * Permitted key operations in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  key_ops: string[];

  /**
   * Key type in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  kty: string;

  /**
   * Modulus in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  n: string;

  /**
   * Additional prime information in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  oth: RsaOtherPrimesInfo[];

  /**
   * First prime factor in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  p: string;

  /**
   * Second prime factor in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  q: string;

  /**
   * CRT coefficient in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  qi: string;

  /**
   * Intended public key use in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  use: string;

  /**
   * Public point x coordinate in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  x: string;

  /**
   * Public point y coordinate in a JSON Web Key. The required members depend on `kty` and the chosen algorithm.
   */
  y: string;
}
