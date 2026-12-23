/**
 * Extends `AsyncIteratorObject` with async generator behavior. Members include `next`, `return` and `throw`.
 */
declare class AsyncGenerator extends AsyncIteratorObject {

  /**
   * Advance the iterator and return its next result. Inspect `done` before reading `value`.
   */
  next(...[value]: [] | [TNext]): Promise<IteratorResult<T, TReturn>>;

  /**
   * Finish iteration early and give the iterator a chance to release resources.
   */
  return(value: TReturn | PromiseLike<TReturn>): Promise<IteratorResult<T, TReturn>>;

  /**
   * Report an exception to the iterator and resume it at the suspended operation.
   */
  throw(e: any): Promise<IteratorResult<T, TReturn>>;
}
