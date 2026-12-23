/**
 * Options for property. Pass to `Object.defineProperty()` and `ProxyHandler.defineProperty()`. Supported fields include `configurable`, `enumerable`, `value` and `writable`.
 */
declare class PropertyDescriptor {

  /**
   * Optional configurable for `PropertyDescriptor`. Pass to `Object.defineProperty()` and `ProxyHandler.defineProperty()`.
   */
  configurable: boolean;

  /**
   * Optional enumerable for `PropertyDescriptor`. Pass to `Object.defineProperty()` and `ProxyHandler.defineProperty()`.
   */
  enumerable: boolean;

  /**
   * Optional value for `PropertyDescriptor`. Pass to `Object.defineProperty()` and `ProxyHandler.defineProperty()`.
   */
  value: any;

  /**
   * Optional writable for `PropertyDescriptor`. Pass to `Object.defineProperty()` and `ProxyHandler.defineProperty()`.
   */
  writable: boolean;

  /**
   * Get on `PropertyDescriptor`. Returns `any`.
   */
  get(): any;

  /**
   * Set on `PropertyDescriptor`. Invoke on an existing instance.
   */
  set(v: any): void;
}
