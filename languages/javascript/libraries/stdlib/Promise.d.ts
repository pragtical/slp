/**
 * Represents the completion of an asynchronous operation
 */
declare class Promise {

  /**
   * Creates a Promise that is resolved with an array of results when all of the provided Promises resolve, or rejected when any Promise is rejected.
   */
  static all(values: Iterable<T | PromiseLike<T>>): Promise<Awaited<T>[]>;

  /**
   * Creates a Promise that is resolved or rejected when any of the provided Promises are resolved or rejected.
   */
  static race(values: Iterable<T | PromiseLike<T>>): Promise<Awaited<T>>;

  /**
   * A reference to the prototype.
   */
  static prototype: Promise<any>;

  /**
   * Construct an instance with `new Promise(executor)`.
   *
   * Creates a new Promise.
   * @param executor A callback used to initialize the promise. This callback is passed two arguments: a resolve callback used to resolve the promise with a value or the result of another promise, and a reject callback used to reject the promise with a provided reason or error.
   */
  constructor(executor: (resolve: (value: T | PromiseLike<T>) => void, reject: (reason?: any) => void) => void);

  /**
   * Creates a Promise that is resolved with an array of results when all of the provided Promises resolve, or rejected when any Promise is rejected.
   */
  static all(values: T): Promise<{ -readonly [P in keyof T]: Awaited<T[P]>; }>;

  /**
   * Creates a Promise that is resolved or rejected when any of the provided Promises are resolved or rejected.
   */
  static race(values: T): Promise<Awaited<T[number]>>;

  /**
   * Creates a new rejected promise for the provided reason.
   */
  static reject(reason?: any): Promise<T>;

  /**
   * Creates a new resolved promise.
   */
  static resolve(): Promise<void>;

  /**
   * Creates a new resolved promise for the provided value.
   */
  static resolve(value: T): Promise<Awaited<T>>;

  /**
   * Creates a new resolved promise for the provided value.
   */
  static resolve(value: T | PromiseLike<T>): Promise<Awaited<T>>;

  /**
   * Attaches a callback that is invoked when the Promise is settled (fulfilled or rejected). The resolved value cannot be modified from the callback.
   */
  finally(onfinally?: (() => void) | undefined | null): Promise<T>;

  /**
   * Creates a Promise that is resolved with an array of results when all of the provided Promises resolve or reject.
   */
  static allSettled(values: T): Promise<{ -readonly [P in keyof T]: PromiseSettledResult<Awaited<T[P]>>; }>;

  /**
   * Creates a Promise that is resolved with an array of results when all of the provided Promises resolve or reject.
   */
  static allSettled(values: Iterable<T | PromiseLike<T>>): Promise<PromiseSettledResult<Awaited<T>>[]>;

  /**
   * The any function returns a promise that is fulfilled by the first given promise to be fulfilled, or rejected with an AggregateError containing an array of rejection reasons if all of the given promises are rejected. It resolves all elements of the passed iterable to promises as it runs this algorithm.
   */
  static any(values: T): Promise<Awaited<T[number]>>;

  /**
   * The any function returns a promise that is fulfilled by the first given promise to be fulfilled, or rejected with an AggregateError containing an array of rejection reasons if all of the given promises are rejected. It resolves all elements of the passed iterable to promises as it runs this algorithm.
   */
  static any(values: Iterable<T | PromiseLike<T>>): Promise<Awaited<T>>;

  /**
   * Creates a new Promise and returns it in an object, along with its resolve and reject functions.
   */
  static withResolvers(): PromiseWithResolvers<T>;

  /**
   * Takes a callback of any kind (returns or throws, synchronously or asynchronously) and wraps its result in a Promise.
   */
  static try(callbackFn: (...args: U) => T | PromiseLike<T>, ...args: U): Promise<Awaited<T>>;

  /**
   * Attaches callbacks for the resolution and/or rejection of the Promise.
   */
  then(onfulfilled?: ((value: T) => TResult1 | PromiseLike<TResult1>) | undefined | null, onrejected?: ((reason: any) => TResult2 | PromiseLike<TResult2>) | undefined | null): Promise<TResult1 | TResult2>;

  /**
   * Attaches a callback for only the rejection of the Promise.
   */
  catch(onrejected?: ((reason: any) => TResult | PromiseLike<TResult>) | undefined | null): Promise<T | TResult>;
}
