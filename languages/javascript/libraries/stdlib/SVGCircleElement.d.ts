/**
 * The **`SVGCircleElement`** interface is an interface for the <circle> element.
 */
declare class SVGCircleElement extends SVGGeometryElement {

  /**
   * The **`cx`** read-only property of the SVGCircleElement interface reflects the cx attribute of a <circle> element and by that defines the x-coordinate of the circle's center.<
   */
  cx: SVGAnimatedLength;

  /**
   * The **`cy`** read-only property of the SVGCircleElement interface reflects the cy attribute of a <circle> element and by that defines the y-coordinate of the circle's center.
   */
  cy: SVGAnimatedLength;

  /**
   * The **`r`** read-only property of the SVGCircleElement interface reflects the r attribute of a <circle> element and by that defines the radius of the circle.
   */
  r: SVGAnimatedLength;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGCircleElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGCircleElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGCircleElement`. Use it to inspect the instance API.
   */
  static prototype: SVGCircleElement;

  /**
   * Construct an instance with `new SVGCircleElement()`.
   *
   * The **`SVGCircleElement`** interface is an interface for the <circle> element.
   */
  constructor();
}
