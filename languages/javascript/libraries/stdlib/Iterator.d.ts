/**
 * Read successive values with `next()` until the returned `done` flag is true.
 */
declare class Iterator extends IteratorObjectConstructor {

  /**
   * Advance the iterator and return its next result. Inspect `done` before reading `value`.
   */
  next(...[value]: [] | [TNext]): IteratorResult<T, TReturn>;

  /**
   * Finish iteration early and give the iterator a chance to release resources.
   */
  return(value?: TReturn): IteratorResult<T, TReturn>;

  /**
   * Report an exception to the iterator and resume it at the suspended operation.
   */
  throw(e?: any): IteratorResult<T, TReturn>;

  /**
   * Creates a native iterator from an iterator or iterable object. Returns its input if the input already inherits from the built-in Iterator class.
   */
  static from(value: Iterator<T, unknown, undefined> | Iterable<T, unknown, undefined>): IteratorObject<T, undefined, unknown>;
}
