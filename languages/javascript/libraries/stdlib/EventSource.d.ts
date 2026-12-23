/**
 * The **`EventSource`** interface is web content's interface to server-sent events.
 */
declare class EventSource extends EventTarget {

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/EventSource/error_event)
   */
  onerror: ((this: EventSource, ev: Event) => any) | null;

  /**
   * Assign a callback for the `message` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/EventSource/message_event)
   */
  onmessage: ((this: EventSource, ev: MessageEvent) => any) | null;

  /**
   * Assign a callback for the `open` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/EventSource/open_event)
   */
  onopen: ((this: EventSource, ev: Event) => any) | null;

  /**
   * The **`readyState`** read-only property of the EventSource interface returns a number representing the state of the connection.
   */
  readyState: number;

  /**
   * The **`url`** read-only property of the EventSource interface returns a string representing the URL of the source.
   */
  url: string;

  /**
   * The **`withCredentials`** read-only property of the EventSource interface returns a boolean value indicating whether the EventSource object was instantiated with CORS credentials set.
   */
  withCredentials: boolean;

  /**
   * The **`close()`** method of the EventSource interface closes the connection, if one is made, and sets the EventSource.readyState attribute to 2 (closed).
   */
  close(): void;

  /**
   * Named value for connecting on `EventSource`. Compare against `EventSource.CONNECTING` to avoid depending on the numeric code.
   */
  CONNECTING: 0;

  /**
   * Named value for open on `EventSource`. Compare against `EventSource.OPEN` to avoid depending on the numeric code.
   */
  OPEN: 1;

  /**
   * Named value for closed on `EventSource`. Compare against `EventSource.CLOSED` to avoid depending on the numeric code.
   */
  CLOSED: 2;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: EventSource, ev: EventSourceEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: (this: EventSource, event: MessageEvent) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: EventSource, ev: EventSourceEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: (this: EventSource, event: MessageEvent) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `EventSource`. Use it to inspect the instance API.
   */
  static prototype: EventSource;

  /**
   * Construct an instance with `new EventSource(url, eventSourceInitDict)`.
   *
   * The **`EventSource`** interface is web content's interface to server-sent events.
   */
  constructor(url: string | URL, eventSourceInitDict?: EventSourceInit);

  /**
   * Named value for connecting on `EventSource`. Compare against `EventSource.CONNECTING` to avoid depending on the numeric code.
   */
  static CONNECTING: 0;

  /**
   * Named value for open on `EventSource`. Compare against `EventSource.OPEN` to avoid depending on the numeric code.
   */
  static OPEN: 1;

  /**
   * Named value for closed on `EventSource`. Compare against `EventSource.CLOSED` to avoid depending on the numeric code.
   */
  static CLOSED: 2;
}
