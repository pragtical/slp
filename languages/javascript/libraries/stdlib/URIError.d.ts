/**
 * Extends `ErrorConstructor` with URI error behavior. Members include `prototype`.
 */
declare class URIError extends ErrorConstructor {

  /**
   * Construct an instance with `new URIError(message, options)`.
   */
  constructor(message?: string, options?: ErrorOptions);

  /**
   * Construct an instance with `new URIError(message)`.
   */
  constructor(message?: string);

  /**
   * Prototype providing shared instance members of `URIError`. Changes can affect existing instances.
   */
  static prototype: URIError;
}
