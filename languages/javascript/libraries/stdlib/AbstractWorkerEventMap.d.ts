/**
 * Abstract worker event map interface. Pass to `SharedWorker.addEventListener()` and `SharedWorker.removeEventListener()`.
 */
declare class AbstractWorkerEventMap {

  /**
   * The `error` event supplies a `ErrorEvent` to a listener registered for this name.
   */
  error: ErrorEvent;
}
