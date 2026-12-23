/**
 * The **`SVGFECompositeElement`** interface corresponds to the <feComposite> element.
 */
declare class SVGFECompositeElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`in1`** read-only property of the SVGFECompositeElement interface reflects the in attribute of the given <feComposite> element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`in2`** read-only property of the SVGFECompositeElement interface reflects the in2 attribute of the given <feComposite> element.
   */
  in2: SVGAnimatedString;

  /**
   * The **`k1`** read-only property of the SVGFECompositeElement interface reflects the k1 attribute of the given <feComposite> element.
   */
  k1: SVGAnimatedNumber;

  /**
   * The **`k2`** read-only property of the SVGFECompositeElement interface reflects the k2 attribute of the given <feComposite> element.
   */
  k2: SVGAnimatedNumber;

  /**
   * The **`k3`** read-only property of the SVGFECompositeElement interface reflects the k3 attribute of the given <feComposite> element.
   */
  k3: SVGAnimatedNumber;

  /**
   * The **`k4`** read-only property of the SVGFECompositeElement interface reflects the k4 attribute of the given <feComposite> element.
   */
  k4: SVGAnimatedNumber;

  /**
   * The **`operator`** read-only property of the SVGFECompositeElement interface reflects the operator attribute of the given <feComposite> element.
   */
  operator: SVGAnimatedEnumeration;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_FECOMPOSITE_OPERATOR_UNKNOWN: 0;

  /**
   * Corresponds to the value `over`.
   */
  SVG_FECOMPOSITE_OPERATOR_OVER: 1;

  /**
   * Corresponds to the value `in`.
   */
  SVG_FECOMPOSITE_OPERATOR_IN: 2;

  /**
   * Corresponds to the value `out`.
   */
  SVG_FECOMPOSITE_OPERATOR_OUT: 3;

  /**
   * Corresponds to the value `atop`.
   */
  SVG_FECOMPOSITE_OPERATOR_ATOP: 4;

  /**
   * Corresponds to the value `xor`.
   */
  SVG_FECOMPOSITE_OPERATOR_XOR: 5;

  /**
   * Corresponds to the value `arithmetic`.
   */
  SVG_FECOMPOSITE_OPERATOR_ARITHMETIC: 6;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFECompositeElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFECompositeElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFECompositeElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFECompositeElement;

  /**
   * Construct an instance with `new SVGFECompositeElement()`.
   *
   * The **`SVGFECompositeElement`** interface corresponds to the <feComposite> element.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_FECOMPOSITE_OPERATOR_UNKNOWN: 0;

  /**
   * Corresponds to the value `over`.
   */
  static SVG_FECOMPOSITE_OPERATOR_OVER: 1;

  /**
   * Corresponds to the value `in`.
   */
  static SVG_FECOMPOSITE_OPERATOR_IN: 2;

  /**
   * Corresponds to the value `out`.
   */
  static SVG_FECOMPOSITE_OPERATOR_OUT: 3;

  /**
   * Corresponds to the value `atop`.
   */
  static SVG_FECOMPOSITE_OPERATOR_ATOP: 4;

  /**
   * Corresponds to the value `xor`.
   */
  static SVG_FECOMPOSITE_OPERATOR_XOR: 5;

  /**
   * Corresponds to the value `arithmetic`.
   */
  static SVG_FECOMPOSITE_OPERATOR_ARITHMETIC: 6;
}
