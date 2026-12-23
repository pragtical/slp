/**
 * The **`Crypto`** interface represents basic cryptography features available in the current context. It allows access to a cryptographically strong random number generator and to cryptographic primitives.
 */
declare class Crypto {

  /**
   * The **`Crypto.subtle`** read-only property returns a SubtleCrypto which can then be used to perform low-level cryptographic operations. Available only in secure contexts.
   */
  subtle: SubtleCrypto;

  /**
   * The **`Crypto.getRandomValues()`** method lets you get cryptographically strong random values. The array given as the parameter is filled with random numbers (random in its cryptographic meaning).
   */
  getRandomValues(array: T): T;

  /**
   * The **`randomUUID()`** method of the Crypto interface is used to generate a v4 UUID using a cryptographically secure random number generator. Available only in secure contexts.
   */
  randomUUID(): `${string}-${string}-${string}-${string}-${string}`;

  /**
   * Prototype shared by instances of `Crypto`. Use it to inspect the instance API.
   */
  static prototype: Crypto;

  /**
   * Construct an instance with `new Crypto()`.
   *
   * The **`Crypto`** interface represents basic cryptography features available in the current context. It allows access to a cryptographically strong random number generator and to cryptographic primitives.
   */
  constructor();
}
