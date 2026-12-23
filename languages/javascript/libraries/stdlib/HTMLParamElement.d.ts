/**
 * The **`HTMLParamElement`** interface provides special properties (beyond those of the regular HTMLElement object interface it inherits) for manipulating <param> elements, representing a pair of a key and a value that acts as a parameter for an <object> element.
 */
declare class HTMLParamElement extends HTMLElement {

  /**
   * Reflects the `name` setting for the legacy `<param>` element. Prefer modern HTML and CSS for new documents.
   */
  name: string;

  /**
   * Reflects the `type` setting for the legacy `<param>` element. Prefer modern HTML and CSS for new documents.
   */
  type: string;

  /**
   * A string representing the value of the
   */
  value: string;

  /**
   * Reflects the `valuetype` setting for the legacy `<param>` element. Prefer modern HTML and CSS for new documents.
   */
  valueType: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLParamElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLParamElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLParamElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLParamElement;

  /**
   * Construct an instance with `new HTMLParamElement()`.
   *
   * The **`HTMLParamElement`** interface provides special properties (beyond those of the regular HTMLElement object interface it inherits) for manipulating <param> elements, representing a pair of a key and a value that acts as a parameter for an <object> element.
   */
  constructor();
}
