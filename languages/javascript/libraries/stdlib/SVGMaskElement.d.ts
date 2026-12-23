/**
 * The **`SVGMaskElement`** interface provides access to the properties of <mask> elements, as well as methods to manipulate them.
 */
declare class SVGMaskElement extends SVGElement {

  /**
   * The read-only **`height`** property of the SVGMaskElement interface returns an SVGAnimatedLength object containing the value of the height attribute of the <mask>.
   */
  height: SVGAnimatedLength;

  /**
   * The read-only **`maskContentUnits`** property of the SVGMaskElement interface reflects the maskContentUnits attribute. It indicates which coordinate system to use for the contents of the <mask> element.
   */
  maskContentUnits: SVGAnimatedEnumeration;

  /**
   * The read-only **`maskUnits`** property of the SVGMaskElement interface reflects the maskUnits attribute of a <mask> element which defines the coordinate system to use for the mask of the element.
   */
  maskUnits: SVGAnimatedEnumeration;

  /**
   * The read-only **`width`** property of the SVGMaskElement interface returns an SVGAnimatedLength object containing the value of the width attribute of the <mask>.
   */
  width: SVGAnimatedLength;

  /**
   * The read-only **`x`** property of the SVGMaskElement interface returns an SVGAnimatedLength object containing the value of the x attribute of the <mask>. It represents the x-axis coordinate of the top-left corner of the masking area.
   */
  x: SVGAnimatedLength;

  /**
   * The read-onl**`y`** y property of the SVGMaskElement interface returns an SVGAnimatedLength object containing the value of the y attribute of the <mask>. It represents the y-axis coordinate of the top-left corner of the masking area.
   */
  y: SVGAnimatedLength;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGMaskElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGMaskElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGMaskElement`. Use it to inspect the instance API.
   */
  static prototype: SVGMaskElement;

  /**
   * Construct an instance with `new SVGMaskElement()`.
   *
   * The **`SVGMaskElement`** interface provides access to the properties of <mask> elements, as well as methods to manipulate them.
   */
  constructor();
}
