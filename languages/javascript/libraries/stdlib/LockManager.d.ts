/**
 * The **`LockManager`** interface of the Web Locks API provides methods for requesting a new Lock object and querying for an existing Lock object. To get an instance of LockManager, call navigator.locks. Available only in secure contexts.
 */
declare class LockManager {

  /**
   * The **`query()`** method of the LockManager interface returns a Promise that resolves with an object containing information about held and pending locks.
   */
  query(): Promise<LockManagerSnapshot>;

  /**
   * The **`request()`** method of the LockManager interface requests a Lock object with parameters specifying its name and characteristics. The requested Lock is passed to a callback, while the function itself returns a Promise that resolves (or rejects) with the result of the callback after the lock is released, or rejects if the request is aborted.
   */
  request(name: string, callback: LockGrantedCallback<T>): Promise<Awaited<T>>;

  /**
   * The **`request()`** method of the LockManager interface requests a Lock object with parameters specifying its name and characteristics. The requested Lock is passed to a callback, while the function itself returns a Promise that resolves (or rejects) with the result of the callback after the lock is released, or rejects if the request is aborted.
   */
  request(name: string, options: LockOptions, callback: LockGrantedCallback<T>): Promise<Awaited<T>>;

  /**
   * Prototype shared by instances of `LockManager`. Use it to inspect the instance API.
   */
  static prototype: LockManager;

  /**
   * Construct an instance with `new LockManager()`.
   *
   * The **`LockManager`** interface of the Web Locks API provides methods for requesting a new Lock object and querying for an existing Lock object. To get an instance of LockManager, call navigator.locks. Available only in secure contexts.
   */
  constructor();
}
