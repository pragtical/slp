/**
 * The **`SVGFESpotLightElement`** interface corresponds to the <feSpotLight> element.
 */
declare class SVGFESpotLightElement extends SVGElement {

  /**
   * The **`limitingConeAngle`** read-only property of the SVGFESpotLightElement interface reflects the limitingConeAngle attribute of the given <feSpotLight> element.
   */
  limitingConeAngle: SVGAnimatedNumber;

  /**
   * The **`pointsAtX`** read-only property of the SVGFESpotLightElement interface reflects the pointsAtX attribute of the given <feSpotLight> element.
   */
  pointsAtX: SVGAnimatedNumber;

  /**
   * The **`pointsAtY`** read-only property of the SVGFESpotLightElement interface reflects the pointsAtY attribute of the given <feSpotLight> element.
   */
  pointsAtY: SVGAnimatedNumber;

  /**
   * The **`pointsAtZ`** read-only property of the SVGFESpotLightElement interface reflects the pointsAtZ attribute of the given <feSpotLight> element.
   */
  pointsAtZ: SVGAnimatedNumber;

  /**
   * The **`specularExponent`** read-only property of the SVGFESpotLightElement interface reflects the specularExponent attribute of the given <feSpotLight> element.
   */
  specularExponent: SVGAnimatedNumber;

  /**
   * The **`x`** read-only property of the SVGFESpotLightElement interface describes the horizontal coordinate of the position of an SVG filter primitive as a SVGAnimatedNumber.
   */
  x: SVGAnimatedNumber;

  /**
   * The **`y`** read-only property of the SVGFESpotLightElement interface describes the vertical coordinate of the position of an SVG filter primitive as a SVGAnimatedNumber.
   */
  y: SVGAnimatedNumber;

  /**
   * The **`z`** read-only property of the SVGFESpotLightElement interface describes the z-axis value of the position of an SVG filter primitive as a SVGAnimatedNumber. A positive Z-axis comes out towards the person viewing the content.
   */
  z: SVGAnimatedNumber;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFESpotLightElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFESpotLightElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFESpotLightElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFESpotLightElement;

  /**
   * Construct an instance with `new SVGFESpotLightElement()`.
   *
   * The **`SVGFESpotLightElement`** interface corresponds to the <feSpotLight> element.
   */
  constructor();
}
