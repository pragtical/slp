/**
 * Extends `ErrorConstructor` with type error behavior. Members include `prototype`.
 */
declare class TypeError extends ErrorConstructor {

  /**
   * Construct an instance with `new TypeError(message, options)`.
   */
  constructor(message?: string, options?: ErrorOptions);

  /**
   * Construct an instance with `new TypeError(message)`.
   */
  constructor(message?: string);

  /**
   * Prototype providing shared instance members of `TypeError`. Changes can affect existing instances.
   */
  static prototype: TypeError;
}
