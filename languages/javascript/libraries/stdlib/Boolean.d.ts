/**
 * Boolean interface. Members include `prototype`.
 */
declare class Boolean {

  /**
   * Construct an instance with `new Boolean(value)`.
   */
  constructor(value?: any);

  /**
   * Prototype providing shared instance members of `Boolean`. Changes can affect existing instances.
   */
  static prototype: Boolean;
}
