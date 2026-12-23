/**
 * Promise with resolvers interface. Returned by `Promise.withResolvers()`.
 */
declare class PromiseWithResolvers {

  /**
   * The `Promise` that was rejected.
   */
  promise: Promise<T>;

  /**
   * Required resolve for `PromiseWithResolvers`. Returned by `Promise.withResolvers()`.
   */
  resolve: (value: T | PromiseLike<T>) => void;

  /**
   * Required reject for `PromiseWithResolvers`. Returned by `Promise.withResolvers()`.
   */
  reject: (reason?: any) => void;
}
