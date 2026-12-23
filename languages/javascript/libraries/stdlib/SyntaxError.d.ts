/**
 * Extends `ErrorConstructor` with syntax error behavior. Members include `prototype`.
 */
declare class SyntaxError extends ErrorConstructor {

  /**
   * Construct an instance with `new SyntaxError(message, options)`.
   */
  constructor(message?: string, options?: ErrorOptions);

  /**
   * Construct an instance with `new SyntaxError(message)`.
   */
  constructor(message?: string);

  /**
   * Prototype providing shared instance members of `SyntaxError`. Changes can affect existing instances.
   */
  static prototype: SyntaxError;
}
