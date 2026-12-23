/**
 * The **`Worker`** interface of the Web Workers API represents a background task that can be created via script, which can send messages back to its creator.
 */
declare class Worker extends EventTarget,AbstractWorker,MessageEventTarget {

  /**
   * The **`postMessage()`** method of the Worker interface sends a message to the worker. The first parameter is the data to send to the worker. The data may be any JavaScript object that can be handled by the structured clone algorithm.
   */
  postMessage(message: any, transfer: Transferable[]): void;

  /**
   * The `postMessage()` method of the `Worker` interface sends a message to the worker. The first parameter is the data to send to the worker. The data may be any JavaScript object that can be handled by the structured clone algorithm.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Worker/postMessage)
   */
  postMessage(message: any, options?: StructuredSerializeOptions): void;

  /**
   * The **`terminate()`** method of the Worker interface immediately terminates the Worker. This does not offer the worker an opportunity to finish its operations; it is stopped at once.
   */
  terminate(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Worker, ev: WorkerEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Worker, ev: WorkerEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Worker`. Use it to inspect the instance API.
   */
  static prototype: Worker;

  /**
   * Construct an instance with `new Worker(scriptURL, options)`.
   *
   * The **`Worker`** interface of the Web Workers API represents a background task that can be created via script, which can send messages back to its creator.
   */
  constructor(scriptURL: string | URL, options?: WorkerOptions);
}
