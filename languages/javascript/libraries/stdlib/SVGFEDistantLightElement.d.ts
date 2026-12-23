/**
 * The **`SVGFEDistantLightElement`** interface corresponds to the <feDistantLight> element.
 */
declare class SVGFEDistantLightElement extends SVGElement {

  /**
   * The **`azimuth`** read-only property of the SVGFEDistantLightElement interface reflects the azimuth attribute of the given <feDistantLight> element.
   */
  azimuth: SVGAnimatedNumber;

  /**
   * The **`elevation`** read-only property of the SVGFEDistantLightElement interface reflects the elevation attribute of the given <feDistantLight> element.
   */
  elevation: SVGAnimatedNumber;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEDistantLightElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEDistantLightElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEDistantLightElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEDistantLightElement;

  /**
   * Construct an instance with `new SVGFEDistantLightElement()`.
   *
   * The **`SVGFEDistantLightElement`** interface corresponds to the <feDistantLight> element.
   */
  constructor();
}
