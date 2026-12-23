/**
 * The **`SVGComponentTransferFunctionElement`** interface represents a base interface used by the component transfer function interfaces.
 */
declare class SVGComponentTransferFunctionElement extends SVGElement {

  /**
   * The **`amplitude`** read-only property of the SVGComponentTransferFunctionElement interface reflects the amplitude attribute of the given element.
   */
  amplitude: SVGAnimatedNumber;

  /**
   * The **`exponent`** read-only property of the SVGComponentTransferFunctionElement interface reflects the exponent attribute of the given element.
   */
  exponent: SVGAnimatedNumber;

  /**
   * The **`intercept`** read-only property of the SVGComponentTransferFunctionElement interface reflects the intercept attribute of the given element.
   */
  intercept: SVGAnimatedNumber;

  /**
   * The **`offset`** read-only property of the SVGComponentTransferFunctionElement interface reflects the offset attribute of the given element.
   */
  offset: SVGAnimatedNumber;

  /**
   * The **`slope`** read-only property of the SVGComponentTransferFunctionElement interface reflects the slope attribute of the given element.
   */
  slope: SVGAnimatedNumber;

  /**
   * The **`tableValues`** read-only property of the SVGComponentTransferFunctionElement interface reflects the tableValues attribute of the given element.
   */
  tableValues: SVGAnimatedNumberList;

  /**
   * The **`type`** read-only property of the SVGComponentTransferFunctionElement interface reflects the type attribute of the given element. It takes one of the SVG_FECOMPONENTTRANSFER_TYPE_* constants defined on this interface.
   */
  type: SVGAnimatedEnumeration;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_FECOMPONENTTRANSFER_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `identity`.
   */
  SVG_FECOMPONENTTRANSFER_TYPE_IDENTITY: 1;

  /**
   * Corresponds to the value `table`.
   */
  SVG_FECOMPONENTTRANSFER_TYPE_TABLE: 2;

  /**
   * Corresponds to the value `discrete`.
   */
  SVG_FECOMPONENTTRANSFER_TYPE_DISCRETE: 3;

  /**
   * Corresponds to the value `linear`.
   */
  SVG_FECOMPONENTTRANSFER_TYPE_LINEAR: 4;

  /**
   * Corresponds to the value `gamma`.
   */
  SVG_FECOMPONENTTRANSFER_TYPE_GAMMA: 5;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGComponentTransferFunctionElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGComponentTransferFunctionElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGComponentTransferFunctionElement`. Use it to inspect the instance API.
   */
  static prototype: SVGComponentTransferFunctionElement;

  /**
   * Construct an instance with `new SVGComponentTransferFunctionElement()`.
   *
   * The **`SVGComponentTransferFunctionElement`** interface represents a base interface used by the component transfer function interfaces.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_FECOMPONENTTRANSFER_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `identity`.
   */
  static SVG_FECOMPONENTTRANSFER_TYPE_IDENTITY: 1;

  /**
   * Corresponds to the value `table`.
   */
  static SVG_FECOMPONENTTRANSFER_TYPE_TABLE: 2;

  /**
   * Corresponds to the value `discrete`.
   */
  static SVG_FECOMPONENTTRANSFER_TYPE_DISCRETE: 3;

  /**
   * Corresponds to the value `linear`.
   */
  static SVG_FECOMPONENTTRANSFER_TYPE_LINEAR: 4;

  /**
   * Corresponds to the value `gamma`.
   */
  static SVG_FECOMPONENTTRANSFER_TYPE_GAMMA: 5;
}
