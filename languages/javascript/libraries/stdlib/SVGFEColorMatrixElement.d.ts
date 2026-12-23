/**
 * The **`SVGFEColorMatrixElement`** interface corresponds to the <feColorMatrix> element.
 */
declare class SVGFEColorMatrixElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`in1`** read-only property of the SVGFEColorMatrixElement interface reflects the in attribute of the given element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`type`** read-only property of the SVGFEColorMatrixElement interface reflects the type attribute of the given element. It takes one of the SVG_FECOLORMATRIX_TYPE_* constants defined on this interface.
   */
  type: SVGAnimatedEnumeration;

  /**
   * The **`values`** read-only property of the SVGFEColorMatrixElement interface reflects the values attribute of the given element.
   */
  values: SVGAnimatedNumberList;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_FECOLORMATRIX_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `matrix`.
   */
  SVG_FECOLORMATRIX_TYPE_MATRIX: 1;

  /**
   * Corresponds to the value `saturate`.
   */
  SVG_FECOLORMATRIX_TYPE_SATURATE: 2;

  /**
   * Corresponds to the value `hueRotate`.
   */
  SVG_FECOLORMATRIX_TYPE_HUEROTATE: 3;

  /**
   * Corresponds to the value `luminanceToAlpha`.
   */
  SVG_FECOLORMATRIX_TYPE_LUMINANCETOALPHA: 4;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEColorMatrixElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEColorMatrixElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEColorMatrixElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEColorMatrixElement;

  /**
   * Construct an instance with `new SVGFEColorMatrixElement()`.
   *
   * The **`SVGFEColorMatrixElement`** interface corresponds to the <feColorMatrix> element.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_FECOLORMATRIX_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `matrix`.
   */
  static SVG_FECOLORMATRIX_TYPE_MATRIX: 1;

  /**
   * Corresponds to the value `saturate`.
   */
  static SVG_FECOLORMATRIX_TYPE_SATURATE: 2;

  /**
   * Corresponds to the value `hueRotate`.
   */
  static SVG_FECOLORMATRIX_TYPE_HUEROTATE: 3;

  /**
   * Corresponds to the value `luminanceToAlpha`.
   */
  static SVG_FECOLORMATRIX_TYPE_LUMINANCETOALPHA: 4;
}
