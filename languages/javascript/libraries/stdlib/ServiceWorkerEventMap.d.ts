/**
 * Extends `AbstractWorkerEventMap` with service worker event map behavior. Pass to `ServiceWorker.addEventListener()` and `ServiceWorker.removeEventListener()`.
 */
declare class ServiceWorkerEventMap extends AbstractWorkerEventMap {

  /**
   * The `statechange` event supplies a `Event` to a listener registered for this name.
   */
  statechange: Event;
}
