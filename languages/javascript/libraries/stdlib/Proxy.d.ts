/**
 * Proxy interface. Members include `revocable`.
 */
declare class Proxy {

  /**
   * Creates a revocable Proxy object.
   */
  static revocable(target: T, handler: ProxyHandler<T>): { proxy: T; revoke: () => void; };

  /**
   * Construct an instance with `new Proxy(target, handler)`.
   *
   * Creates a Proxy object. The Proxy object allows you to create an object that can be used in place of the original object, but which may redefine fundamental Object operations like getting, setting, and defining properties. Proxy objects are commonly used to log property accesses, validate, format, or sanitize inputs.
   * @param target A target object to wrap with Proxy.
   * @param handler An object whose properties define the behavior of Proxy when an operation is attempted on it.
   */
  constructor(target: T, handler: ProxyHandler<T>);
}
