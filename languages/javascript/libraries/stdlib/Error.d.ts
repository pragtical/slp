/**
 * Error interface. Members include `cause`, `name`, `message` and `stack`.
 */
declare class Error {

  /**
   * Optional cause for `Error`. Supply the field as `cause: unknown`.
   */
  cause: unknown;

  /**
   * Construct an instance with `new Error(message, options)`.
   */
  constructor(message?: string, options?: ErrorOptions);

  /**
   * Required name for `Error`. Supply the field as `name: string`.
   */
  name: string;

  /**
   * A string containing a human-readable error message describing the problem.
   */
  message: string;

  /**
   * Optional stack for `Error`. Supply the field as `stack: string`.
   */
  stack: string;

  /**
   * Construct an instance with `new Error(message)`.
   */
  constructor(message?: string);

  /**
   * Prototype providing shared instance members of `Error`. Changes can affect existing instances.
   */
  static prototype: Error;
}
