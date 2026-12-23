/**
 * The **`SVGFEOffsetElement`** interface corresponds to the <feOffset> element.
 */
declare class SVGFEOffsetElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`dx`** read-only property of the SVGFEOffsetElement interface reflects the dx attribute of the given <feOffset> element.
   */
  dx: SVGAnimatedNumber;

  /**
   * The **`dy`** read-only property of the SVGFEOffsetElement interface reflects the dy attribute of the given <feOffset> element.
   */
  dy: SVGAnimatedNumber;

  /**
   * The **`in1`** read-only property of the SVGFEOffsetElement interface reflects the in attribute of the given <feOffset> element.
   */
  in1: SVGAnimatedString;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEOffsetElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEOffsetElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEOffsetElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEOffsetElement;

  /**
   * Construct an instance with `new SVGFEOffsetElement()`.
   *
   * The **`SVGFEOffsetElement`** interface corresponds to the <feOffset> element.
   */
  constructor();
}
