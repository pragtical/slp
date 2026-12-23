/**
 * The **`HTMLBaseElement`** interface contains the base URI for a document. This object inherits all of the properties and methods as described in the HTMLElement interface.
 */
declare class HTMLBaseElement extends HTMLElement {

  /**
   * The **`href`** property of the HTMLBaseElement interface contains a string that is the URL to use as the base for relative URLs.
   */
  href: string;

  /**
   * The **`target`** property of the HTMLBaseElement interface is a string that represents the default target tab to show the resulting output for hyperlinks and form elements.
   */
  target: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLBaseElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLBaseElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLBaseElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLBaseElement;

  /**
   * Construct an instance with `new HTMLBaseElement()`.
   *
   * The **`HTMLBaseElement`** interface contains the base URI for a document. This object inherits all of the properties and methods as described in the HTMLElement interface.
   */
  constructor();
}
