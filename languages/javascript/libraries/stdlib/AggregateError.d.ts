/**
 * Extends `Error` with aggregate error behavior. Members include `errors` and `prototype`.
 */
declare class AggregateError extends Error {

  /**
   * Required errors for `AggregateError`. Supply the field as `errors: any[]`.
   */
  errors: any[];

  /**
   * Construct an instance with `new AggregateError(errors, message)`.
   */
  constructor(errors: Iterable<any>, message?: string);

  /**
   * Prototype providing shared instance members of `AggregateError`. Changes can affect existing instances.
   */
  static prototype: AggregateError;

  /**
   * Construct an instance with `new AggregateError(errors, message, options)`.
   */
  constructor(errors: Iterable<any>, message?: string, options?: ErrorOptions);
}
