/**
 * The **`SVGFEBlendElement`** interface corresponds to the <feBlend> element.
 */
declare class SVGFEBlendElement extends SVGElement,SVGFilterPrimitiveStandardAttributes {

  /**
   * The **`in1`** read-only property of the SVGFEBlendElement interface reflects the in attribute of the given element.
   */
  in1: SVGAnimatedString;

  /**
   * The **`in2`** read-only property of the SVGFEBlendElement interface reflects the in2 attribute of the given element.
   */
  in2: SVGAnimatedString;

  /**
   * The **`mode`** read-only property of the SVGFEBlendElement interface reflects the mode attribute of the given element. It takes one of the SVG_FEBLEND_MODE_* constants defined on this interface.
   */
  mode: SVGAnimatedEnumeration;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_FEBLEND_MODE_UNKNOWN: 0;

  /**
   * Corresponds to the value `normal`.
   */
  SVG_FEBLEND_MODE_NORMAL: 1;

  /**
   * Corresponds to the value `multiply`.
   */
  SVG_FEBLEND_MODE_MULTIPLY: 2;

  /**
   * Corresponds to the value `screen`.
   */
  SVG_FEBLEND_MODE_SCREEN: 3;

  /**
   * Corresponds to the value `darken`.
   */
  SVG_FEBLEND_MODE_DARKEN: 4;

  /**
   * Corresponds to the value `lighten`.
   */
  SVG_FEBLEND_MODE_LIGHTEN: 5;

  /**
   * Identifies the mode overlay setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_OVERLAY: 6;

  /**
   * Identifies the mode color dodge setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_COLOR_DODGE: 7;

  /**
   * Identifies the mode color burn setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_COLOR_BURN: 8;

  /**
   * Identifies the mode hard light setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_HARD_LIGHT: 9;

  /**
   * Identifies the mode soft light setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_SOFT_LIGHT: 10;

  /**
   * Identifies the mode difference setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_DIFFERENCE: 11;

  /**
   * Identifies the mode exclusion setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_EXCLUSION: 12;

  /**
   * Identifies the mode hue setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_HUE: 13;

  /**
   * Identifies the mode saturation setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_SATURATION: 14;

  /**
   * Identifies the mode color setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_COLOR: 15;

  /**
   * Identifies the mode luminosity setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  SVG_FEBLEND_MODE_LUMINOSITY: 16;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGFEBlendElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGFEBlendElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGFEBlendElement`. Use it to inspect the instance API.
   */
  static prototype: SVGFEBlendElement;

  /**
   * Construct an instance with `new SVGFEBlendElement()`.
   *
   * The **`SVGFEBlendElement`** interface corresponds to the <feBlend> element.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_FEBLEND_MODE_UNKNOWN: 0;

  /**
   * Corresponds to the value `normal`.
   */
  static SVG_FEBLEND_MODE_NORMAL: 1;

  /**
   * Corresponds to the value `multiply`.
   */
  static SVG_FEBLEND_MODE_MULTIPLY: 2;

  /**
   * Corresponds to the value `screen`.
   */
  static SVG_FEBLEND_MODE_SCREEN: 3;

  /**
   * Corresponds to the value `darken`.
   */
  static SVG_FEBLEND_MODE_DARKEN: 4;

  /**
   * Corresponds to the value `lighten`.
   */
  static SVG_FEBLEND_MODE_LIGHTEN: 5;

  /**
   * Identifies the mode overlay setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_OVERLAY: 6;

  /**
   * Identifies the mode color dodge setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_COLOR_DODGE: 7;

  /**
   * Identifies the mode color burn setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_COLOR_BURN: 8;

  /**
   * Identifies the mode hard light setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_HARD_LIGHT: 9;

  /**
   * Identifies the mode soft light setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_SOFT_LIGHT: 10;

  /**
   * Identifies the mode difference setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_DIFFERENCE: 11;

  /**
   * Identifies the mode exclusion setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_EXCLUSION: 12;

  /**
   * Identifies the mode hue setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_HUE: 13;

  /**
   * Identifies the mode saturation setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_SATURATION: 14;

  /**
   * Identifies the mode color setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_COLOR: 15;

  /**
   * Identifies the mode luminosity setting on `SVGFEBlendElement`. Read the filter’s animated enumeration through `baseVal` or `animVal`.
   */
  static SVG_FEBLEND_MODE_LUMINOSITY: 16;
}
