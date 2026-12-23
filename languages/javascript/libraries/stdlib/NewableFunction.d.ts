/**
 * Extends `Function` with newable function behavior. Members include `apply`, `call` and `bind`.
 */
declare class NewableFunction extends Function {

  /**
   * Calls the function with the specified object as the this value and the elements of specified array as the arguments.
   */
  apply(this: new () => T, thisArg: T): void;

  /**
   * Calls the function with the specified object as the this value and the elements of specified array as the arguments.
   */
  apply(this: new (...args: A) => T, thisArg: T, args: A): void;

  /**
   * Calls the function with the specified object as the this value and the specified rest arguments as the arguments.
   */
  call(this: new (...args: A) => T, thisArg: T, ...args: A): void;

  /**
   * For a given function, creates a bound function that has the same body as the original function. The this object of the bound function is associated with the specified object, and has the specified initial parameters.
   */
  bind(this: T, thisArg: any): T;

  /**
   * For a given function, creates a bound function that has the same body as the original function. The this object of the bound function is associated with the specified object, and has the specified initial parameters.
   */
  bind(this: new (...args: [...A, ...B]) => R, thisArg: any, ...args: A): new (...args: B) => R;
}
