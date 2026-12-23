/**
 * Extends `ErrorConstructor` with range error behavior. Members include `prototype`.
 */
declare class RangeError extends ErrorConstructor {

  /**
   * Construct an instance with `new RangeError(message, options)`.
   */
  constructor(message?: string, options?: ErrorOptions);

  /**
   * Construct an instance with `new RangeError(message)`.
   */
  constructor(message?: string);

  /**
   * Prototype providing shared instance members of `RangeError`. Changes can affect existing instances.
   */
  static prototype: RangeError;
}
