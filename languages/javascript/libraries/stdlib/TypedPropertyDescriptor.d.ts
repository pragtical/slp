/**
 * Options for typed property. Returned by `Object.getOwnPropertyDescriptors()`. Supported fields include `enumerable`, `configurable`, `writable` and `value`.
 */
declare class TypedPropertyDescriptor {

  /**
   * Optional enumerable for `TypedPropertyDescriptor`. Returned by `Object.getOwnPropertyDescriptors()`.
   */
  enumerable: boolean;

  /**
   * Optional configurable for `TypedPropertyDescriptor`. Returned by `Object.getOwnPropertyDescriptors()`.
   */
  configurable: boolean;

  /**
   * Optional writable for `TypedPropertyDescriptor`. Returned by `Object.getOwnPropertyDescriptors()`.
   */
  writable: boolean;

  /**
   * Optional value for `TypedPropertyDescriptor`. Returned by `Object.getOwnPropertyDescriptors()`.
   */
  value: T;

  /**
   * Optional get for `TypedPropertyDescriptor`. Returned by `Object.getOwnPropertyDescriptors()`.
   */
  get: () => T;

  /**
   * Optional set for `TypedPropertyDescriptor`. Returned by `Object.getOwnPropertyDescriptors()`.
   */
  set: (value: T) => void;
}
