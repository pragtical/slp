/**
 * The **`SVGPathElement`** interface corresponds to the <path> element.
 */
declare class SVGPathElement extends SVGGeometryElement {

  /**
   * The **`pathLength`** read-only property of the SVGPathElement interface reflects the pathLength attribute of the given <path> element.
   */
  pathLength: SVGAnimatedNumber;

  /**
   * The **`getPointAtLength()`** method of the SVGPathElement interface returns the point at a given distance along the path.
   */
  getPointAtLength(distance: number): DOMPoint;

  /**
   * The **`getTotalLength()`** method of the SVGPathElement interface returns the user agent's computed value for the total length of the path in user units.
   */
  getTotalLength(): number;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGPathElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGPathElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGPathElement`. Use it to inspect the instance API.
   */
  static prototype: SVGPathElement;

  /**
   * Construct an instance with `new SVGPathElement()`.
   *
   * The **`SVGPathElement`** interface corresponds to the <path> element.
   */
  constructor();
}
