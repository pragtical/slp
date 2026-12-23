/**
 * The **`HTMLFrameSetElement`** interface provides special properties (beyond those of the regular HTMLElement interface they also inherit) for manipulating <frameset> elements.
 */
declare class HTMLFrameSetElement extends HTMLElement,WindowEventHandlers {

  /**
   * Reflects the `cols` setting for the legacy `<frameset>` element. Prefer modern HTML and CSS for new documents.
   */
  cols: string;

  /**
   * Reflects the `rows` setting for the legacy `<frameset>` element. Prefer modern HTML and CSS for new documents.
   */
  rows: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLFrameSetElement, ev: HTMLFrameSetElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLFrameSetElement, ev: HTMLFrameSetElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLFrameSetElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLFrameSetElement;

  /**
   * Construct an instance with `new HTMLFrameSetElement()`.
   *
   * The **`HTMLFrameSetElement`** interface provides special properties (beyond those of the regular HTMLElement interface they also inherit) for manipulating <frameset> elements.
   */
  constructor();
}
