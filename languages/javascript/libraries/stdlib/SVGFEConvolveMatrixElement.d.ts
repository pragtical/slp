/**
 * The **`SVGFEConvolveMatrixElement`** interface corresponds to the <feConvolveMatrix> element.
 */
declare class SVGFEConvolveMatrixElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`bias`** read-only property of the SVGFEConvolveMatrixElement interface reflects the bias attribute of the given <feConvolveMatrix> element.
   */
  bias: SVGAnimatedNumber;

  /**
   * The **`divisor`** read-only property of the SVGFEConvolveMatrixElement interface reflects the divisor attribute of the given <feConvolveMatrix> element.
   */
  divisor: SVGAnimatedNumber;

  /**
   * The **`edgeMode`** read-only property of the SVGFEConvolveMatrixElement interface reflects the edgeMode attribute of the given <feConvolveMatrix> element. The SVG_EDGEMODE_* constants defined on this interface are represented by the numbers 1 through 3, where the default duplicate is 1, wrap is 2, and none is 3.
   */
  edgeMode: SVGAnimatedEnumeration;

  /**
   * The **`in1`** read-only property of the SVGFEConvolveMatrixElement interface reflects the in attribute of the given <feConvolveMatrix> element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`kernelMatrix`** read-only property of the SVGFEConvolveMatrixElement interface reflects the kernelMatrix attribute of the given <feConvolveMatrix> element.
   */
  kernelMatrix: SVGAnimatedNumberList;

  /**
   * The **`kernelUnitLengthX`** read-only property of the SVGFEConvolveMatrixElement interface reflects the kernelUnitLength attribute of the given <feConvolveMatrix> element.
   */
  kernelUnitLengthX: SVGAnimatedNumber;

  /**
   * The **`kernelUnitLengthY`** read-only property of the SVGFEConvolveMatrixElement interface reflects the kernelUnitLength attribute of the given <feConvolveMatrix> element.
   */
  kernelUnitLengthY: SVGAnimatedNumber;

  /**
   * The **`orderX`** read-only property of the SVGFEConvolveMatrixElement interface reflects the order attribute of the given <feConvolveMatrix> element.
   */
  orderX: SVGAnimatedInteger;

  /**
   * The **`orderY`** read-only property of the SVGFEConvolveMatrixElement interface reflects the order attribute of the given <feConvolveMatrix> element.
   */
  orderY: SVGAnimatedInteger;

  /**
   * The **`preserveAlpha`** read-only property of the SVGFEConvolveMatrixElement interface reflects the preserveAlpha attribute of the given <feConvolveMatrix> element.
   */
  preserveAlpha: SVGAnimatedBoolean;

  /**
   * The **`targetX`** read-only property of the SVGFEConvolveMatrixElement interface reflects the targetX attribute of the given <feConvolveMatrix> element.
   */
  targetX: SVGAnimatedInteger;

  /**
   * The **`targetY`** read-only property of the SVGFEConvolveMatrixElement interface reflects the targetY attribute of the given <feConvolveMatrix> element.
   */
  targetY: SVGAnimatedInteger;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_EDGEMODE_UNKNOWN: 0;

  /**
   * Corresponds to the value `duplicate`.
   */
  SVG_EDGEMODE_DUPLICATE: 1;

  /**
   * Corresponds to the value `wrap`.
   */
  SVG_EDGEMODE_WRAP: 2;

  /**
   * Corresponds to the value `none`.
   */
  SVG_EDGEMODE_NONE: 3;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEConvolveMatrixElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEConvolveMatrixElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEConvolveMatrixElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEConvolveMatrixElement;

  /**
   * Construct an instance with `new SVGFEConvolveMatrixElement()`.
   *
   * The **`SVGFEConvolveMatrixElement`** interface corresponds to the <feConvolveMatrix> element.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_EDGEMODE_UNKNOWN: 0;

  /**
   * Corresponds to the value `duplicate`.
   */
  static SVG_EDGEMODE_DUPLICATE: 1;

  /**
   * Corresponds to the value `wrap`.
   */
  static SVG_EDGEMODE_WRAP: 2;

  /**
   * Corresponds to the value `none`.
   */
  static SVG_EDGEMODE_NONE: 3;
}
