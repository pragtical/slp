/**
 * A **`MediaQueryList`** object stores information on a media query applied to a document, with support for both immediate and event-driven matching against the state of the document.
 */
declare class MediaQueryList extends EventTarget {

  /**
   * The **`matches`** read-only property of the MediaQueryList interface is a boolean value that returns true if the document currently matches the media query list, or false if not.
   */
  matches: boolean;

  /**
   * The **`media`** read-only property of the MediaQueryList interface is a string representing a serialized media query.
   */
  media: string;

  /**
   * Assign a callback for the `change` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaQueryList/change_event)
   */
  onchange: ((this: MediaQueryList, ev: MediaQueryListEvent) => any) | null;

  /**
   * The deprecated **`addListener()`** method of the MediaQueryList interface adds a listener to the MediaQueryListener that will run a custom callback function in response to the media query status changing.
   */
  addListener(callback: ((this: MediaQueryList, ev: MediaQueryListEvent) => any) | null): void;

  /**
   * The **`removeListener()`** method of the MediaQueryList interface removes a listener from the MediaQueryListener.
   */
  removeListener(callback: ((this: MediaQueryList, ev: MediaQueryListEvent) => any) | null): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: MediaQueryList, ev: MediaQueryListEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: MediaQueryList, ev: MediaQueryListEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `MediaQueryList`. Use it to inspect the instance API.
   */
  static prototype: MediaQueryList;

  /**
   * Construct an instance with `new MediaQueryList()`.
   *
   * A **`MediaQueryList`** object stores information on a media query applied to a document, with support for both immediate and event-driven matching against the state of the document.
   */
  constructor();
}
