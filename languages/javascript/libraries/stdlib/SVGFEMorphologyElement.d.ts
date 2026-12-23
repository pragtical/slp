/**
 * The **`SVGFEMorphologyElement`** interface corresponds to the <feMorphology> element.
 */
declare class SVGFEMorphologyElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`in1`** read-only property of the SVGFEMorphologyElement interface reflects the in attribute of the given <feMorphology> element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`operator`** read-only property of the SVGFEMorphologyElement interface reflects the operator attribute of the given <feMorphology> element. It takes one of the SVG_MORPHOLOGY_OPERATOR_* constants defined on this interface.
   */
  operator: SVGAnimatedEnumeration;

  /**
   * The **`radiusX`** read-only property of the SVGFEMorphologyElement interface reflects the X component of the radius attribute of the given <feMorphology> element.
   */
  radiusX: SVGAnimatedNumber;

  /**
   * The **`radiusY`** read-only property of the SVGFEMorphologyElement interface reflects the Y component of the radius attribute of the given <feMorphology> element.
   */
  radiusY: SVGAnimatedNumber;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_MORPHOLOGY_OPERATOR_UNKNOWN: 0;

  /**
   * Corresponds to the value `erode`.
   */
  SVG_MORPHOLOGY_OPERATOR_ERODE: 1;

  /**
   * Corresponds to the value `dilate`.
   */
  SVG_MORPHOLOGY_OPERATOR_DILATE: 2;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEMorphologyElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEMorphologyElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEMorphologyElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEMorphologyElement;

  /**
   * Construct an instance with `new SVGFEMorphologyElement()`.
   *
   * The **`SVGFEMorphologyElement`** interface corresponds to the <feMorphology> element.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_MORPHOLOGY_OPERATOR_UNKNOWN: 0;

  /**
   * Corresponds to the value `erode`.
   */
  static SVG_MORPHOLOGY_OPERATOR_ERODE: 1;

  /**
   * Corresponds to the value `dilate`.
   */
  static SVG_MORPHOLOGY_OPERATOR_DILATE: 2;
}
