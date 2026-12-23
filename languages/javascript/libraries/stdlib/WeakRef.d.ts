/**
 * Weak ref interface. Members include `deref` and `prototype`.
 */
declare class WeakRef {

  /**
   * Returns the WeakRef instance's target value, or undefined if the target value has been reclaimed. In es2023 the value can be either a symbol or an object, in previous versions only object is permissible.
   */
  deref(): T | undefined;

  /**
   * Prototype providing shared instance members of `WeakRef`. Changes can affect existing instances.
   */
  static prototype: WeakRef<any>;

  /**
   * Construct an instance with `new WeakRef(target)`.
   *
   * Creates a WeakRef instance for the given target value. In es2023 the value can be either a symbol or an object, in previous versions only object is permissible.
   * @param target The target value for the WeakRef instance.
   */
  constructor(target: T);
}
