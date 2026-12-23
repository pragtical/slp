/**
 * Extends `ErrorConstructor` with eval error behavior. Members include `prototype`.
 */
declare class EvalError extends ErrorConstructor {

  /**
   * Construct an instance with `new EvalError(message, options)`.
   */
  constructor(message?: string, options?: ErrorOptions);

  /**
   * Construct an instance with `new EvalError(message)`.
   */
  constructor(message?: string);

  /**
   * Prototype providing shared instance members of `EvalError`. Changes can affect existing instances.
   */
  static prototype: EvalError;
}
