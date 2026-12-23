/**
 * The SVGGradient interface is a base interface used by SVGLinearGradientElement and SVGRadialGradientElement.
 */
declare class SVGGradientElement extends SVGElement,SVGURIReference {

  /**
   * The **`gradientTransform`** read-only property of the SVGGradientElement interface reflects the gradientTransform attribute of the given element.
   */
  gradientTransform: SVGAnimatedTransformList;

  /**
   * The **`gradientUnits`** read-only property of the SVGGradientElement interface reflects the gradientUnits attribute of the given element. It takes one of the SVG_UNIT_TYPE_* constants defined in SVGUnitTypes.
   */
  gradientUnits: SVGAnimatedEnumeration;

  /**
   * The **`spreadMethod`** read-only property of the SVGGradientElement interface reflects the spreadMethod attribute of the given element. It takes one of the SVG_SPREADMETHOD_* constants defined on this interface.
   */
  spreadMethod: SVGAnimatedEnumeration;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_SPREADMETHOD_UNKNOWN: 0;

  /**
   * Corresponds to value `pad`.
   */
  SVG_SPREADMETHOD_PAD: 1;

  /**
   * Corresponds to value `reflect`.
   */
  SVG_SPREADMETHOD_REFLECT: 2;

  /**
   * Corresponds to value `repeat`.
   */
  SVG_SPREADMETHOD_REPEAT: 3;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGGradientElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGGradientElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGGradientElement`. Use it to inspect the instance API.
   */
  static prototype: SVGGradientElement;

  /**
   * Construct an instance with `new SVGGradientElement()`.
   *
   * The SVGGradient interface is a base interface used by SVGLinearGradientElement and SVGRadialGradientElement.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_SPREADMETHOD_UNKNOWN: 0;

  /**
   * Corresponds to value `pad`.
   */
  static SVG_SPREADMETHOD_PAD: 1;

  /**
   * Corresponds to value `reflect`.
   */
  static SVG_SPREADMETHOD_REFLECT: 2;

  /**
   * Corresponds to value `repeat`.
   */
  static SVG_SPREADMETHOD_REPEAT: 3;
}
