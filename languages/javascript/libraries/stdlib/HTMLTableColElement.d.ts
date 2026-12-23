/**
 * The **`HTMLTableColElement`** interface provides properties for manipulating single or grouped table column elements.
 */
declare class HTMLTableColElement extends HTMLElement {

  /**
   * The **`align`** property of the HTMLTableColElement interface is a string indicating how to horizontally align text in a table <col> column element.
   */
  align: string;

  /**
   * The **`ch`** property of the HTMLTableColElement interface does nothing. It reflects the char attribute of the <col> element.
   */
  ch: string;

  /**
   * The **`chOff`** property of the HTMLTableColElement interface does nothing. It reflects the charoff attribute of the <col> element.
   */
  chOff: string;

  /**
   * The **`span`** property of the HTMLTableColElement interface represents the number of columns this <col> or <colgroup> must span; this lets the column occupy space across multiple columns of the table. It reflects the span attribute.
   */
  span: number;

  /**
   * The **`vAlign`** property of the HTMLTableColElement interface is a string indicating how to vertically align text in a table <col> column element.
   */
  vAlign: string;

  /**
   * A number, in media pixels, representing the width of the video frame (the visible decoded pixels, without aspect ratio adjustments).
   */
  width: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLTableColElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLTableColElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLTableColElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLTableColElement;

  /**
   * Construct an instance with `new HTMLTableColElement()`.
   *
   * The **`HTMLTableColElement`** interface provides properties for manipulating single or grouped table column elements.
   */
  constructor();
}
