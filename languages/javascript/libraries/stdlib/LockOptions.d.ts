/**
 * Options for lock. Pass to `LockManager.request()`. Supported fields include `ifAvailable`, `mode`, `signal` and `steal`.
 */
declare class LockOptions {

  /**
   * If `true`, the lock request will only be granted if it is not already held.
   */
  ifAvailable: boolean;

  /**
   * Set the initial `mode` value for `Lock`. The `mode` read-only property of the `Lock` interface returns the access mode passed to `LockManager.request()` when the lock was requested. The mode is either `"exclusive"` (the default) or `"shared"`.
   */
  mode: LockMode;

  /**
   * An `AbortSignal` (the `signal` property of an `AbortController`);
   */
  signal: AbortSignal;

  /**
   * If `true`, then any held locks with the same name will be released, and the request will be granted, preempting any queued requests for it.
   */
  steal: boolean;
}
