/**
 * The **`SVGFETurbulenceElement`** interface corresponds to the <feTurbulence> element.
 */
declare class SVGFETurbulenceElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`baseFrequencyX`** read-only property of the SVGFETurbulenceElement interface reflects the X component of the baseFrequency attribute of the given <feTurbulence> element.
   */
  baseFrequencyX: SVGAnimatedNumber;

  /**
   * The **`baseFrequencyY`** read-only property of the SVGFETurbulenceElement interface reflects the Y component of the baseFrequency attribute of the given <feTurbulence> element.
   */
  baseFrequencyY: SVGAnimatedNumber;

  /**
   * The **`numOctaves`** read-only property of the SVGFETurbulenceElement interface reflects the numOctaves attribute of the given <feTurbulence> element.
   */
  numOctaves: SVGAnimatedInteger;

  /**
   * The **`seed`** read-only property of the SVGFETurbulenceElement interface reflects the seed attribute of the given <feTurbulence> element.
   */
  seed: SVGAnimatedNumber;

  /**
   * The **`stitchTiles`** read-only property of the SVGFETurbulenceElement interface reflects the stitchTiles attribute of the given <feTurbulence> element. It takes one of the SVG_STITCHTYPE_* constants defined on this interface.
   */
  stitchTiles: SVGAnimatedEnumeration;

  /**
   * The **`type`** read-only property of the SVGFETurbulenceElement interface reflects the type attribute of the given <feTurbulence> element. It takes one of the SVG_TURBULENCE_TYPE_* constants defined on this interface.
   */
  type: SVGAnimatedEnumeration;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_TURBULENCE_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `fractalNoise`.
   */
  SVG_TURBULENCE_TYPE_FRACTALNOISE: 1;

  /**
   * Corresponds to the value `turbulence`.
   */
  SVG_TURBULENCE_TYPE_TURBULENCE: 2;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_STITCHTYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `stitch`.
   */
  SVG_STITCHTYPE_STITCH: 1;

  /**
   * Corresponds to the value `noStitch`.
   */
  SVG_STITCHTYPE_NOSTITCH: 2;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFETurbulenceElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFETurbulenceElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFETurbulenceElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFETurbulenceElement;

  /**
   * Construct an instance with `new SVGFETurbulenceElement()`.
   *
   * The **`SVGFETurbulenceElement`** interface corresponds to the <feTurbulence> element.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_TURBULENCE_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `fractalNoise`.
   */
  static SVG_TURBULENCE_TYPE_FRACTALNOISE: 1;

  /**
   * Corresponds to the value `turbulence`.
   */
  static SVG_TURBULENCE_TYPE_TURBULENCE: 2;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_STITCHTYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `stitch`.
   */
  static SVG_STITCHTYPE_STITCH: 1;

  /**
   * Corresponds to the value `noStitch`.
   */
  static SVG_STITCHTYPE_NOSTITCH: 2;
}
