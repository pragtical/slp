/**
 * Creates a new function.
 */
declare class Function {

  /**
   * Returns the name of the function. Function names are read-only and can not be changed.
   */
  name: string;

  /**
   * Calls the function, substituting the specified object for the this value of the function, and the specified array for the arguments of the function.
   */
  apply(this: Function, thisArg: any, argArray?: any): any;

  /**
   * Calls a method of an object, substituting another object for the current object.
   */
  call(this: Function, thisArg: any, ...argArray: any[]): any;

  /**
   * For a given function, creates a bound function that has the same body as the original function. The this object of the bound function is associated with the specified object, and has the specified initial parameters.
   */
  bind(this: Function, thisArg: any, ...argArray: any[]): any;

  /**
   * Returns a string representation of a function.
   */
  toString(): string;

  /**
   * Prototype providing shared instance members of `Function`. Changes can affect existing instances.
   */
  prototype: any;

  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  length: number;

  /**
   * Required arguments for `Function`. Pass to `ProxyHandler.construct()`.
   */
  arguments: any;

  /**
   * Required caller for `Function`. Pass to `ProxyHandler.construct()`.
   */
  caller: Function;

  /**
   * Construct an instance with `new Function(args)`.
   *
   * Creates a new function.
   * @param args A list of arguments the function accepts.
   */
  constructor(...args: string[]);

  /**
   * Prototype providing shared instance members of `Function`. Changes can affect existing instances.
   */
  static prototype: Function;
}
