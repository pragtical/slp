/**
 * Extends `HTMLElement` with HTML directory element behavior. Members include `compact`, `addEventListener` and `removeEventListener`.
 */
declare class HTMLDirectoryElement extends HTMLElement {

  /**
   * Reflects the `compact` setting for the legacy `<directory>` element. Prefer modern HTML and CSS for new documents.
   */
  compact: boolean;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLDirectoryElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLDirectoryElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLDirectoryElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLDirectoryElement;

  /**
   * Construct an instance with `new HTMLDirectoryElement()`.
   */
  constructor();
}
