/**
 * Object interface. Members include `assign`, `getOwnPropertySymbols`, `keys` and `is`.
 */
declare class Object {

  /**
   * Copy the values of all of the enumerable own properties from one or more source objects to a target object. Returns the target object.
   */
  static assign(target: T, source: U): T & U;

  /**
   * Copy the values of all of the enumerable own properties from one or more source objects to a target object. Returns the target object.
   */
  static assign(target: T, source1: U, source2: V): T & U & V;

  /**
   * Copy the values of all of the enumerable own properties from one or more source objects to a target object. Returns the target object.
   */
  static assign(target: T, source1: U, source2: V, source3: W): T & U & V & W;

  /**
   * Copy the values of all of the enumerable own properties from one or more source objects to a target object. Returns the target object.
   */
  static assign(target: object, ...sources: any[]): any;

  /**
   * Returns an array of all symbol properties found directly on object o.
   */
  static getOwnPropertySymbols(o: any): symbol[];

  /**
   * Returns the names of the enumerable string properties and methods of an object.
   */
  static keys(o: {}): string[];

  /**
   * Returns true if the values are the same value, false otherwise.
   */
  static is(value1: any, value2: any): boolean;

  /**
   * Sets the prototype of a specified object o to object proto or null. Returns the object o.
   */
  static setPrototypeOf(o: any, proto: object | null): any;

  /**
   * Returns an array of values of the enumerable own properties of an object
   */
  static values(o: { [s: string]: T; } | ArrayLike<T>): T[];

  /**
   * Returns an array of values of the enumerable own properties of an object
   */
  static values(o: {}): any[];

  /**
   * Returns an array of key/values of the enumerable own properties of an object
   */
  static entries(o: { [s: string]: T; } | ArrayLike<T>): [string, T][];

  /**
   * Returns an array of key/values of the enumerable own properties of an object
   */
  static entries(o: {}): [string, any][];

  /**
   * Returns an object containing all own property descriptors of an object
   */
  static getOwnPropertyDescriptors(o: T): { [P in keyof T]: TypedPropertyDescriptor<T[P]>; } & { [x: string]: PropertyDescriptor; };

  /**
   * Returns an object created by key-value entries for properties and methods
   */
  static fromEntries(entries: Iterable<readonly [PropertyKey, T]>): { [k: string]: T; };

  /**
   * Returns an object created by key-value entries for properties and methods
   */
  static fromEntries(entries: Iterable<readonly any[]>): any;

  /**
   * Determines whether an object has a property with the specified name.
   */
  static hasOwn(o: object, v: PropertyKey): boolean;

  /**
   * Groups members of an iterable according to the return value of the passed callback.
   */
  static groupBy(items: Iterable<T>, keySelector: (item: T, index: number) => K): Partial<Record<K, T[]>>;

  /**
   * The initial value of Object.prototype.constructor is the standard built-in Object constructor.
   */
  ["constructor"]: Function;

  /**
   * Returns a string representation of an object.
   */
  toString(): string;

  /**
   * Returns a date converted to a string using the current locale.
   */
  toLocaleString(): string;

  /**
   * Returns the primitive value of the specified object.
   */
  valueOf(): Object;

  /**
   * Determines whether an object has a property with the specified name.
   */
  hasOwnProperty(v: PropertyKey): boolean;

  /**
   * Determines whether an object exists in another object's prototype chain.
   */
  isPrototypeOf(v: Object): boolean;

  /**
   * Determines whether a specified property is enumerable.
   */
  propertyIsEnumerable(v: PropertyKey): boolean;

  /**
   * Construct an instance with `new Object(value)`.
   */
  constructor(value?: any);

  /**
   * A reference to the prototype for a class of objects.
   */
  static prototype: Object;

  /**
   * Returns the prototype of an object.
   */
  static getPrototypeOf(o: any): any;

  /**
   * Gets the own property descriptor of the specified object. An own property descriptor is one that is defined directly on the object and is not inherited from the object's prototype.
   */
  static getOwnPropertyDescriptor(o: any, p: PropertyKey): PropertyDescriptor | undefined;

  /**
   * Returns the names of the own properties of an object. The own properties of an object are those that are defined directly on that object, and are not inherited from the object's prototype. The properties of an object include both fields (objects) and functions.
   */
  static getOwnPropertyNames(o: any): string[];

  /**
   * Creates an object that has the specified prototype or that has null prototype.
   */
  static create(o: object | null): any;

  /**
   * Creates an object that has the specified prototype, and that optionally contains specified properties.
   */
  static create(o: object | null, properties: PropertyDescriptorMap & ThisType<any>): any;

  /**
   * Adds a property to an object, or modifies attributes of an existing property.
   */
  static defineProperty(o: T, p: PropertyKey, attributes: PropertyDescriptor & ThisType<any>): T;

  /**
   * Adds one or more properties to an object, and/or modifies attributes of existing properties.
   */
  static defineProperties(o: T, properties: PropertyDescriptorMap & ThisType<any>): T;

  /**
   * Prevents the modification of attributes of existing properties, and prevents the addition of new properties.
   */
  static seal(o: T): T;

  /**
   * Prevents the modification of existing property attributes and values, and prevents the addition of new properties.
   */
  static freeze(f: T): T;

  /**
   * Prevents the modification of existing property attributes and values, and prevents the addition of new properties.
   */
  static freeze(o: T): Readonly<T>;

  /**
   * Prevents the modification of existing property attributes and values, and prevents the addition of new properties.
   */
  static freeze(o: T): Readonly<T>;

  /**
   * Prevents the addition of new properties to an object.
   */
  static preventExtensions(o: T): T;

  /**
   * Returns true if existing property attributes cannot be modified in an object and new properties cannot be added to the object.
   */
  static isSealed(o: any): boolean;

  /**
   * Returns true if existing property attributes and values cannot be modified in an object, and new properties cannot be added to the object.
   */
  static isFrozen(o: any): boolean;

  /**
   * Returns a value that indicates whether new properties can be added to an object.
   */
  static isExtensible(o: any): boolean;

  /**
   * Returns the names of the enumerable string properties and methods of an object.
   */
  static keys(o: object): string[];
}
