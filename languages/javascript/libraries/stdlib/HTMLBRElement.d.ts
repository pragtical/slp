/**
 * The **`HTMLBRElement`** interface represents an HTML line break element (<br>). It inherits from HTMLElement.
 */
declare class HTMLBRElement extends HTMLElement {

  /**
   * Reflects the `clear` setting for the legacy `<br>` element. Prefer modern HTML and CSS for new documents.
   */
  clear: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLBRElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLBRElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLBRElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLBRElement;

  /**
   * Construct an instance with `new HTMLBRElement()`.
   *
   * The **`HTMLBRElement`** interface represents an HTML line break element (<br>). It inherits from HTMLElement.
   */
  constructor();
}
