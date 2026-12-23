/**
 * Extends `ErrorConstructor` with reference error behavior. Members include `prototype`.
 */
declare class ReferenceError extends ErrorConstructor {

  /**
   * Construct an instance with `new ReferenceError(message, options)`.
   */
  constructor(message?: string, options?: ErrorOptions);

  /**
   * Construct an instance with `new ReferenceError(message)`.
   */
  constructor(message?: string);

  /**
   * Prototype providing shared instance members of `ReferenceError`. Changes can affect existing instances.
   */
  static prototype: ReferenceError;
}
