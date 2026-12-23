/**
 * Options for idle request. Pass to `requestIdleCallback()` and `window.requestIdleCallback()`. Supported fields include `timeout`.
 */
declare class IdleRequestOptions {

  /**
   * If the number of milliseconds represented by this parameter has elapsed and the callback has not already been called, then a task to execute the callback is queued in the event loop (even if doing so risks causing a negative performance impact). `timeout` must be a positive value or it is ignored.
   */
  timeout: number;
}
