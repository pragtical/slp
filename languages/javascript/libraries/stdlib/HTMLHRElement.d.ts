/**
 * The **`HTMLHRElement`** interface provides special properties (beyond those of the HTMLElement interface it also has available to it by inheritance) for manipulating <hr> elements.
 */
declare class HTMLHRElement extends HTMLElement {

  /**
   * Reflects the `align` setting for the legacy `<hr>` element. Prefer modern HTML and CSS for new documents.
   */
  align: string;

  /**
   * Reflects the `color` setting for the legacy `<hr>` element. Prefer modern HTML and CSS for new documents.
   */
  color: string;

  /**
   * Reflects the `noshade` setting for the legacy `<hr>` element. Prefer modern HTML and CSS for new documents.
   */
  noShade: boolean;

  /**
   * Reflects the `size` setting for the legacy `<hr>` element. Prefer modern HTML and CSS for new documents.
   */
  size: string;

  /**
   * A number, in media pixels, representing the width of the video frame (the visible decoded pixels, without aspect ratio adjustments).
   */
  width: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLHRElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLHRElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLHRElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLHRElement;

  /**
   * Construct an instance with `new HTMLHRElement()`.
   *
   * The **`HTMLHRElement`** interface provides special properties (beyond those of the HTMLElement interface it also has available to it by inheritance) for manipulating <hr> elements.
   */
  constructor();
}
