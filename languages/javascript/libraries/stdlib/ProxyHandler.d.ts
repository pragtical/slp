/**
 * Proxy handler interface. Pass to `Proxy.revocable()`.
 */
declare class ProxyHandler {

  /**
   * A trap method for a function call.
   */
  apply(target: T, thisArg: any, argArray: any[]): any;

  /**
   * A trap for the `new` operator.
   */
  construct(target: T, argArray: any[], newTarget: Function): object;

  /**
   * A trap for `Object.defineProperty()`.
   */
  defineProperty(target: T, property: string | symbol, attributes: PropertyDescriptor): boolean;

  /**
   * A trap for the `delete` operator.
   */
  deleteProperty(target: T, p: string | symbol): boolean;

  /**
   * A trap for getting a property value.
   */
  get(target: T, p: string | symbol, receiver: any): any;

  /**
   * A trap for `Object.getOwnPropertyDescriptor()`.
   */
  getOwnPropertyDescriptor(target: T, p: string | symbol): PropertyDescriptor | undefined;

  /**
   * A trap for the `[[GetPrototypeOf]]` internal method.
   */
  getPrototypeOf(target: T): object | null;

  /**
   * A trap for the `in` operator.
   */
  has(target: T, p: string | symbol): boolean;

  /**
   * A trap for `Object.isExtensible()`.
   */
  isExtensible(target: T): boolean;

  /**
   * A trap for `Reflect.ownKeys()`.
   */
  ownKeys(target: T): ArrayLike<string | symbol>;

  /**
   * A trap for `Object.preventExtensions()`.
   */
  preventExtensions(target: T): boolean;

  /**
   * A trap for setting a property value.
   */
  set(target: T, p: string | symbol, newValue: any, receiver: any): boolean;

  /**
   * A trap for `Object.setPrototypeOf()`.
   */
  setPrototypeOf(target: T, v: object | null): boolean;
}
