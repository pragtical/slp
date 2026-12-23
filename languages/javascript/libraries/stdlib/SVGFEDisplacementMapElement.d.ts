/**
 * The **`SVGFEDisplacementMapElement`** interface corresponds to the <feDisplacementMap> element.
 */
declare class SVGFEDisplacementMapElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`in1`** read-only property of the SVGFEDisplacementMapElement interface reflects the in attribute of the given <feDisplacementMap> element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`in2`** read-only property of the SVGFEDisplacementMapElement interface reflects the in2 attribute of the given <feDisplacementMap> element.
   */
  in2: SVGAnimatedString;

  /**
   * The **`scale`** read-only property of the SVGFEDisplacementMapElement interface reflects the scale attribute of the given <feDisplacementMap> element.
   */
  scale: SVGAnimatedNumber;

  /**
   * The **`xChannelSelector`** read-only property of the SVGFEDisplacementMapElement interface reflects the xChannelSelector attribute of the given <feDisplacementMap> element. It takes one of the SVG_CHANNEL_* constants defined on this interface.
   */
  xChannelSelector: SVGAnimatedEnumeration;

  /**
   * The **`yChannelSelector`** read-only property of the SVGFEDisplacementMapElement interface reflects the yChannelSelector attribute of the given <feDisplacementMap> element. It takes one of the SVG_CHANNEL_* constants defined on this interface.
   */
  yChannelSelector: SVGAnimatedEnumeration;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_CHANNEL_UNKNOWN: 0;

  /**
   * Corresponds to the value `R`.
   */
  SVG_CHANNEL_R: 1;

  /**
   * Corresponds to the value `G`.
   */
  SVG_CHANNEL_G: 2;

  /**
   * Corresponds to the value `B`.
   */
  SVG_CHANNEL_B: 3;

  /**
   * Corresponds to the value `A`.
   */
  SVG_CHANNEL_A: 4;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEDisplacementMapElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEDisplacementMapElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEDisplacementMapElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEDisplacementMapElement;

  /**
   * Construct an instance with `new SVGFEDisplacementMapElement()`.
   *
   * The **`SVGFEDisplacementMapElement`** interface corresponds to the <feDisplacementMap> element.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_CHANNEL_UNKNOWN: 0;

  /**
   * Corresponds to the value `R`.
   */
  static SVG_CHANNEL_R: 1;

  /**
   * Corresponds to the value `G`.
   */
  static SVG_CHANNEL_G: 2;

  /**
   * Corresponds to the value `B`.
   */
  static SVG_CHANNEL_B: 3;

  /**
   * Corresponds to the value `A`.
   */
  static SVG_CHANNEL_A: 4;
}
