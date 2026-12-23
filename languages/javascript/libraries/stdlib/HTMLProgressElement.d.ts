/**
 * The **`HTMLProgressElement`** interface provides special properties and methods (beyond the regular HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of <progress> elements.
 */
declare class HTMLProgressElement extends HTMLElement {

  /**
   * The **`HTMLProgressElement.labels`** read-only property returns a NodeList of the <label> elements associated with the <progress> element.
   */
  labels: NodeListOf<HTMLLabelElement>;

  /**
   * The **`max`** property of the HTMLProgressElement interface represents the upper bound of the <progress> element's range.
   */
  max: number;

  /**
   * The **`position`** read-only property of the HTMLProgressElement interface returns current progress of the <progress> element.
   */
  position: number;

  /**
   * The **`value`** property of the HTMLProgressElement interface represents the current progress of the <progress> element.
   */
  value: number;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLProgressElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLProgressElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLProgressElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLProgressElement;

  /**
   * Construct an instance with `new HTMLProgressElement()`.
   *
   * The **`HTMLProgressElement`** interface provides special properties and methods (beyond the regular HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of <progress> elements.
   */
  constructor();
}
