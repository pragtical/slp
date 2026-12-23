/**
 * **`XMLHttpRequestEventTarget`** is the interface that describes the event handlers shared on XMLHttpRequest and XMLHttpRequestUpload.
 */
declare class XMLHttpRequestEventTarget extends EventTarget {

  /**
   * Assign a callback for the `abort` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onabort: ((this: XMLHttpRequest, ev: ProgressEvent) => any) | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onerror: ((this: XMLHttpRequest, ev: ProgressEvent) => any) | null;

  /**
   * Assign a callback for the `load` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onload: ((this: XMLHttpRequest, ev: ProgressEvent) => any) | null;

  /**
   * Assign a callback for the `loadend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onloadend: ((this: XMLHttpRequest, ev: ProgressEvent) => any) | null;

  /**
   * Assign a callback for the `loadstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onloadstart: ((this: XMLHttpRequest, ev: ProgressEvent) => any) | null;

  /**
   * Assign a callback for the `progress` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onprogress: ((this: XMLHttpRequest, ev: ProgressEvent) => any) | null;

  /**
   * Assign a callback for the `timeout` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  ontimeout: ((this: XMLHttpRequest, ev: ProgressEvent) => any) | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: XMLHttpRequestEventTarget, ev: XMLHttpRequestEventTargetEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: XMLHttpRequestEventTarget, ev: XMLHttpRequestEventTargetEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `XMLHttpRequestEventTarget`. Use it to inspect the instance API.
   */
  static prototype: XMLHttpRequestEventTarget;

  /**
   * Construct an instance with `new XMLHttpRequestEventTarget()`.
   *
   * **`XMLHttpRequestEventTarget`** is the interface that describes the event handlers shared on XMLHttpRequest and XMLHttpRequestUpload.
   */
  constructor();
}
