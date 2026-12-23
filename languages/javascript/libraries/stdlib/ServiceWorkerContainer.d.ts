/**
 * The **`ServiceWorkerContainer`** interface of the Service Worker API provides an object representing the service worker as an overall unit in the network ecosystem, including facilities to register, unregister and update service workers, and access the state of service workers and their registrations. Available only in secure contexts.
 */
declare class ServiceWorkerContainer extends EventTarget {

  /**
   * The **`controller`** read-only property of the ServiceWorkerContainer interface represents the active service worker controlling the current page (associated with this ServiceWorkerContainer), or null if the page has no active or activating service worker.
   */
  controller: ServiceWorker | null;

  /**
   * Assign a callback for the `controllerchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/ServiceWorkerContainer/controllerchange_event)
   */
  oncontrollerchange: ((this: ServiceWorkerContainer, ev: Event) => any) | null;

  /**
   * Assign a callback for the `message` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/ServiceWorkerContainer/message_event)
   */
  onmessage: ((this: ServiceWorkerContainer, ev: MessageEvent) => any) | null;

  /**
   * Assign a callback for the `messageerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/ServiceWorkerContainer/messageerror_event)
   */
  onmessageerror: ((this: ServiceWorkerContainer, ev: MessageEvent) => any) | null;

  /**
   * The **`ready`** read-only property of the ServiceWorkerContainer interface provides a way of delaying code execution until a service worker is active.
   */
  ready: Promise<ServiceWorkerRegistration>;

  /**
   * The **`getRegistration()`** method of the ServiceWorkerContainer interface gets a ServiceWorkerRegistration object whose scope URL matches the provided client URL. The method returns a Promise that resolves to a ServiceWorkerRegistration or undefined.
   */
  getRegistration(clientURL?: string | URL): Promise<ServiceWorkerRegistration | undefined>;

  /**
   * The **`getRegistrations()`** method of the ServiceWorkerContainer interface gets all ServiceWorkerRegistrations associated with a ServiceWorkerContainer, in an array. The method returns a Promise that resolves to an array of ServiceWorkerRegistration.
   */
  getRegistrations(): Promise<ReadonlyArray<ServiceWorkerRegistration>>;

  /**
   * The **`register()`** method of the ServiceWorkerContainer interface creates or updates a ServiceWorkerRegistration for the given scope.
   */
  register(scriptURL: string | URL, options?: RegistrationOptions): Promise<ServiceWorkerRegistration>;

  /**
   * The **`startMessages()`** method of the ServiceWorkerContainer interface explicitly starts the flow of messages being dispatched from a service worker to pages under its control (e.g., sent via Client.postMessage()). This can be used to react to sent messages earlier, even before that page's content has finished loading.
   */
  startMessages(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: ServiceWorkerContainer, ev: ServiceWorkerContainerEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: ServiceWorkerContainer, ev: ServiceWorkerContainerEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `ServiceWorkerContainer`. Use it to inspect the instance API.
   */
  static prototype: ServiceWorkerContainer;

  /**
   * Construct an instance with `new ServiceWorkerContainer()`.
   *
   * The **`ServiceWorkerContainer`** interface of the Service Worker API provides an object representing the service worker as an overall unit in the network ecosystem, including facilities to register, unregister and update service workers, and access the state of service workers and their registrations. Available only in secure contexts.
   */
  constructor();
}
