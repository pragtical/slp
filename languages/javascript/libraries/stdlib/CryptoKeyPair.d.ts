/**
 * The `CryptoKeyPair` dictionary of the Web Crypto API represents a key pair for an asymmetric cryptography algorithm, also known as a public-key algorithm.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CryptoKeyPair)
 */
declare class CryptoKeyPair {

  /**
   * Required private key for `CryptoKeyPair`. Returned by `SubtleCrypto.generateKey()`.
   */
  privateKey: CryptoKey;

  /**
   * Required public key for `CryptoKeyPair`. Returned by `SubtleCrypto.generateKey()`.
   */
  publicKey: CryptoKey;
}
