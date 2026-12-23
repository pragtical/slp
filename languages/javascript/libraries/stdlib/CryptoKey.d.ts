/**
 * The **`CryptoKey`** interface of the Web Crypto API represents a cryptographic key obtained from one of the SubtleCrypto methods generateKey(), deriveKey(), importKey(), or unwrapKey(). Available only in secure contexts.
 */
declare class CryptoKey {

  /**
   * The read-only **`algorithm`** property of the CryptoKey interface returns an object describing the algorithm for which this key can be used, and any associated extra parameters.
   */
  algorithm: KeyAlgorithm;

  /**
   * The read-only **`extractable`** property of the CryptoKey interface indicates whether or not the key may be extracted using SubtleCrypto.exportKey() or SubtleCrypto.wrapKey().
   */
  extractable: boolean;

  /**
   * The read-only **`type`** property of the CryptoKey interface indicates which kind of key is represented by the object. It can have the following values:
   */
  type: KeyType;

  /**
   * The read-only **`usages`** property of the CryptoKey interface indicates what can be done with the key.
   */
  usages: KeyUsage[];

  /**
   * Prototype shared by instances of `CryptoKey`. Use it to inspect the instance API.
   */
  static prototype: CryptoKey;

  /**
   * Construct an instance with `new CryptoKey()`.
   *
   * The **`CryptoKey`** interface of the Web Crypto API represents a cryptographic key obtained from one of the SubtleCrypto methods generateKey(), deriveKey(), importKey(), or unwrapKey(). Available only in secure contexts.
   */
  constructor();
}
