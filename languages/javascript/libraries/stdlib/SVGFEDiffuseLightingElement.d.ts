/**
 * The **`SVGFEDiffuseLightingElement`** interface corresponds to the <feDiffuseLighting> element.
 */
declare class SVGFEDiffuseLightingElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`diffuseConstant`** read-only property of the SVGFEDiffuseLightingElement interface reflects the diffuseConstant attribute of the given <feDiffuseLighting> element.
   */
  diffuseConstant: SVGAnimatedNumber;

  /**
   * The **`in1`** read-only property of the SVGFEDiffuseLightingElement interface reflects the in attribute of the given <feDiffuseLighting> element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`kernelUnitLengthX`** read-only property of the SVGFEDiffuseLightingElement interface reflects the X component of the kernelUnitLength attribute of the given <feDiffuseLighting> element.
   */
  kernelUnitLengthX: SVGAnimatedNumber;

  /**
   * The **`kernelUnitLengthY`** read-only property of the SVGFEDiffuseLightingElement interface reflects the Y component of the kernelUnitLength attribute of the given <feDiffuseLighting> element.
   */
  kernelUnitLengthY: SVGAnimatedNumber;

  /**
   * The **`surfaceScale`** read-only property of the SVGFEDiffuseLightingElement interface reflects the surfaceScale attribute of the given <feDiffuseLighting> element.
   */
  surfaceScale: SVGAnimatedNumber;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEDiffuseLightingElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEDiffuseLightingElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEDiffuseLightingElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEDiffuseLightingElement;

  /**
   * Construct an instance with `new SVGFEDiffuseLightingElement()`.
   *
   * The **`SVGFEDiffuseLightingElement`** interface corresponds to the <feDiffuseLighting> element.
   */
  constructor();
}
