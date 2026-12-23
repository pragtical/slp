/**
 * The **`SVGFEDropShadowElement`** interface corresponds to the <feDropShadow> element.
 */
declare class SVGFEDropShadowElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`dx`** read-only property of the SVGFEDropShadowElement interface reflects the dx attribute of the given <feDropShadow> element.
   */
  dx: SVGAnimatedNumber;

  /**
   * The **`dy`** read-only property of the SVGFEDropShadowElement interface reflects the dy attribute of the given <feDropShadow> element.
   */
  dy: SVGAnimatedNumber;

  /**
   * The **`in1`** read-only property of the SVGFEDropShadowElement interface reflects the in attribute of the given <feDropShadow> element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`stdDeviationX`** read-only property of the SVGFEDropShadowElement interface reflects the (possibly automatically computed) X component of the stdDeviation attribute of the given <feDropShadow> element.
   */
  stdDeviationX: SVGAnimatedNumber;

  /**
   * The **`stdDeviationY`** read-only property of the SVGFEDropShadowElement interface reflects the (possibly automatically computed) Y component of the stdDeviation attribute of the given <feDropShadow> element.
   */
  stdDeviationY: SVGAnimatedNumber;

  /**
   * The **`setStdDeviation()`** method of the SVGFEDropShadowElement interface sets the values for the stdDeviation attribute.
   */
  setStdDeviation(stdDeviationX: number, stdDeviationY: number): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEDropShadowElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEDropShadowElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEDropShadowElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEDropShadowElement;

  /**
   * Construct an instance with `new SVGFEDropShadowElement()`.
   *
   * The **`SVGFEDropShadowElement`** interface corresponds to the <feDropShadow> element.
   */
  constructor();
}
