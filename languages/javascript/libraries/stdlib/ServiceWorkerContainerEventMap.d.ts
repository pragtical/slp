/**
 * Service worker container event map interface. Pass to `ServiceWorkerContainer.addEventListener()` and `ServiceWorkerContainer.removeEventListener()`.
 */
declare class ServiceWorkerContainerEventMap {

  /**
   * The `controllerchange` event supplies a `Event` to a listener registered for this name.
   */
  controllerchange: Event;

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `messageerror` event supplies a `MessageEvent` to a listener registered for this name.
   */
  messageerror: MessageEvent;
}
