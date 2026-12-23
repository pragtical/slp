/**
 * The **`SVGFESpecularLightingElement`** interface corresponds to the <feSpecularLighting> element.
 */
declare class SVGFESpecularLightingElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`in1`** read-only property of the SVGFESpecularLightingElement interface reflects the in attribute of the given <feSpecularLighting> element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`kernelUnitLengthX`** read-only property of the SVGFESpecularLightingElement interface reflects the x value of the kernelUnitLength attribute of the given <feSpecularLighting> element.
   */
  kernelUnitLengthX: SVGAnimatedNumber;

  /**
   * The **`kernelUnitLengthY`** read-only property of the SVGFESpecularLightingElement interface reflects the y value of the kernelUnitLength attribute of the given <feSpecularLighting> element.
   */
  kernelUnitLengthY: SVGAnimatedNumber;

  /**
   * The **`specularConstant`** read-only property of the SVGFESpecularLightingElement interface reflects the specularConstant attribute of the given <feSpecularLighting> element.
   */
  specularConstant: SVGAnimatedNumber;

  /**
   * The **`specularExponent`** read-only property of the SVGFESpecularLightingElement interface reflects the specularExponent attribute of the given <feSpecularLighting> element.
   */
  specularExponent: SVGAnimatedNumber;

  /**
   * The **`surfaceScale`** read-only property of the SVGFESpecularLightingElement interface reflects the surfaceScale attribute of the given <feSpecularLighting> element.
   */
  surfaceScale: SVGAnimatedNumber;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFESpecularLightingElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFESpecularLightingElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFESpecularLightingElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFESpecularLightingElement;

  /**
   * Construct an instance with `new SVGFESpecularLightingElement()`.
   *
   * The **`SVGFESpecularLightingElement`** interface corresponds to the <feSpecularLighting> element.
   */
  constructor();
}
