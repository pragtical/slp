/**
 * The **`SVGTextPathElement`** interface corresponds to the <textPath> element.
 */
declare class SVGTextPathElement extends SVGTextContentElement,SVGURIReference {

  /**
   * The **`method`** read-only property of the SVGTextPathElement interface reflects the method attribute of the given <textPath> element. It takes one of the TEXTPATH_METHODTYPE_* constants defined on this interface.
   */
  method: SVGAnimatedEnumeration;

  /**
   * The **`spacing`** read-only property of the SVGTextPathElement interface reflects the spacing attribute of the given <textPath> element. It takes one of the TEXTPATH_SPACINGTYPE_* constants defined on this interface.
   */
  spacing: SVGAnimatedEnumeration;

  /**
   * The **`startOffset`** read-only property of the SVGTextPathElement interface reflects the X component of the startOffset attribute of the given <textPath>, which defines an offset from the start of the path for the initial current text position along the path after converting the path to the <textPath> element's coordinate system.
   */
  startOffset: SVGAnimatedLength;

  /**
   * The type is not one of predefined types.
   */
  TEXTPATH_METHODTYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `align`.
   */
  TEXTPATH_METHODTYPE_ALIGN: 1;

  /**
   * Corresponds to the value `stretch`.
   */
  TEXTPATH_METHODTYPE_STRETCH: 2;

  /**
   * The type is not one of predefined types.
   */
  TEXTPATH_SPACINGTYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `auto`.
   */
  TEXTPATH_SPACINGTYPE_AUTO: 1;

  /**
   * Corresponds to the value `exact`.
   */
  TEXTPATH_SPACINGTYPE_EXACT: 2;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGTextPathElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGTextPathElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGTextPathElement`. Use it to inspect the instance API.
   */
  static prototype: SVGTextPathElement;

  /**
   * Construct an instance with `new SVGTextPathElement()`.
   *
   * The **`SVGTextPathElement`** interface corresponds to the <textPath> element.
   */
  constructor();

  /**
   * The type is not one of predefined types.
   */
  static TEXTPATH_METHODTYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `align`.
   */
  static TEXTPATH_METHODTYPE_ALIGN: 1;

  /**
   * Corresponds to the value `stretch`.
   */
  static TEXTPATH_METHODTYPE_STRETCH: 2;

  /**
   * The type is not one of predefined types.
   */
  static TEXTPATH_SPACINGTYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `auto`.
   */
  static TEXTPATH_SPACINGTYPE_AUTO: 1;

  /**
   * Corresponds to the value `exact`.
   */
  static TEXTPATH_SPACINGTYPE_EXACT: 2;
}
