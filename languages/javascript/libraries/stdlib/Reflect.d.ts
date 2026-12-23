/**
 * Perform object operations explicitly, for example `Reflect.get(target, key)`.
 */
declare namespace Reflect {

  /**
   * Calls the function with the specified object as the this value and the elements of specified array as the arguments.
   */
  function apply(target: (this: T, ...args: A) => R, thisArgument: T, argumentsList: Readonly<A>): R;

  /**
   * Call the target with the supplied receiver and argument list.
   */
  function apply(target: Function, thisArgument: any, argumentsList: ArrayLike<any>): any;

  /**
   * Constructs the target with the elements of specified array as the arguments and the specified constructor as the `new.target` value.
   */
  function construct(target: new (...args: A) => R, argumentsList: Readonly<A>, newTarget?: new (...args: any) => any): R;

  /**
   * Create an instance with the supplied argument list. The optional new target controls the prototype.
   */
  function construct(target: Function, argumentsList: ArrayLike<any>, newTarget?: Function): any;

  /**
   * Adds a property to an object, or modifies attributes of an existing property.
   */
  function defineProperty(target: object, propertyKey: PropertyKey, attributes: PropertyDescriptor & ThisType<any>): boolean;

  /**
   * Removes a property from an object, equivalent to `delete target[propertyKey]`, except it won't throw if `target[propertyKey]` is non-configurable.
   */
  function deleteProperty(target: object, propertyKey: PropertyKey): boolean;

  /**
   * Gets the property of target, equivalent to `target[propertyKey]` when `receiver === target`.
   */
  function get(target: T, propertyKey: P, receiver?: unknown): P extends keyof T ? T[P] : any;

  /**
   * Gets the own property descriptor of the specified object. An own property descriptor is one that is defined directly on the object and is not inherited from the object's prototype.
   */
  function getOwnPropertyDescriptor(target: T, propertyKey: P): TypedPropertyDescriptor<P extends keyof T ? T[P] : any> | undefined;

  /**
   * Returns the prototype of an object.
   */
  function getPrototypeOf(target: object): object | null;

  /**
   * Equivalent to `propertyKey in target`.
   */
  function has(target: object, propertyKey: PropertyKey): boolean;

  /**
   * Returns a value that indicates whether new properties can be added to an object.
   */
  function isExtensible(target: object): boolean;

  /**
   * Returns the string and symbol keys of the own properties of an object. The own properties of an object are those that are defined directly on that object, and are not inherited from the object's prototype.
   */
  function ownKeys(target: object): (string | symbol)[];

  /**
   * Prevents the addition of new properties to an object.
   */
  function preventExtensions(target: object): boolean;

  /**
   * Sets the property of target, equivalent to `target[propertyKey] = value` when `receiver === target`.
   */
  function set(target: T, propertyKey: P, value: P extends keyof T ? T[P] : any, receiver?: any): boolean;

  /**
   * Assign a property on the receiver. Check the Boolean result to detect a failed write.
   */
  function set(target: object, propertyKey: PropertyKey, value: any, receiver?: any): boolean;

  /**
   * Sets the prototype of a specified object o to object proto or null.
   */
  function setPrototypeOf(target: object, proto: object | null): boolean;
}
