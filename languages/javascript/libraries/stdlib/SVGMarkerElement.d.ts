/**
 * The **`SVGMarkerElement`** interface provides access to the properties of <marker> elements, as well as methods to manipulate them. The <marker> element defines the graphics used for drawing marks on a shape.
 */
declare class SVGMarkerElement extends SVGElement,SVGFitToViewBox {

  /**
   * The **`markerHeight`** read-only property of the SVGMarkerElement interface returns an SVGAnimatedLength object containing the height of the <marker> viewport as defined by the markerHeight attribute.
   */
  markerHeight: SVGAnimatedLength;

  /**
   * The **`markerUnits`** read-only property of the SVGMarkerElement interface returns an SVGAnimatedEnumeration object. This object returns an integer which represents the keyword values that the markerUnits attribute accepts.
   */
  markerUnits: SVGAnimatedEnumeration;

  /**
   * The **`markerWidth`** read-only property of the SVGMarkerElement interface returns an SVGAnimatedLength object containing the width of the <marker> viewport as defined by the markerWidth attribute.
   */
  markerWidth: SVGAnimatedLength;

  /**
   * The **`orientAngle`** read-only property of the SVGMarkerElement interface returns an SVGAnimatedAngle object containing the angle of the orient attribute.
   */
  orientAngle: SVGAnimatedAngle;

  /**
   * The **`orientType`** read-only property of the SVGMarkerElement interface returns an SVGAnimatedEnumeration object indicating whether the orient attribute is auto, an angle value, or something else.
   */
  orientType: SVGAnimatedEnumeration;

  /**
   * The **`refX`** read-only property of the SVGMarkerElement interface returns an SVGAnimatedLength object containing the value of the refX attribute of the <marker>.
   */
  refX: SVGAnimatedLength;

  /**
   * The **`refY`** read-only property of the SVGMarkerElement interface returns an SVGAnimatedLength object containing the value of the refY attribute of the <marker>.
   */
  refY: SVGAnimatedLength;

  /**
   * The **`setOrientToAngle()`** method of the SVGMarkerElement interface sets the value of the orient attribute to the value in the SVGAngle passed in.
   */
  setOrientToAngle(angle: SVGAngle): void;

  /**
   * The **`setOrientToAuto()`** method of the SVGMarkerElement interface sets the value of the orient attribute to auto.
   */
  setOrientToAuto(): void;

  /**
   * Named value for markerunits unknown on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKERUNITS_UNKNOWN` to avoid depending on the numeric code.
   */
  SVG_MARKERUNITS_UNKNOWN: 0;

  /**
   * Named value for markerunits userspaceonuse on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKERUNITS_USERSPACEONUSE` to avoid depending on the numeric code.
   */
  SVG_MARKERUNITS_USERSPACEONUSE: 1;

  /**
   * Named value for markerunits strokewidth on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKERUNITS_STROKEWIDTH` to avoid depending on the numeric code.
   */
  SVG_MARKERUNITS_STROKEWIDTH: 2;

  /**
   * Named value for marker orient unknown on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_UNKNOWN` to avoid depending on the numeric code.
   */
  SVG_MARKER_ORIENT_UNKNOWN: 0;

  /**
   * Named value for marker orient auto on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_AUTO` to avoid depending on the numeric code.
   */
  SVG_MARKER_ORIENT_AUTO: 1;

  /**
   * Named value for marker orient angle on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_ANGLE` to avoid depending on the numeric code.
   */
  SVG_MARKER_ORIENT_ANGLE: 2;

  /**
   * Named value for marker orient auto start reverse on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_AUTO_START_REVERSE` to avoid depending on the numeric code.
   */
  SVG_MARKER_ORIENT_AUTO_START_REVERSE: 3;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGMarkerElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGMarkerElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGMarkerElement`. Use it to inspect the instance API.
   */
  static prototype: SVGMarkerElement;

  /**
   * Construct an instance with `new SVGMarkerElement()`.
   *
   * The **`SVGMarkerElement`** interface provides access to the properties of <marker> elements, as well as methods to manipulate them. The <marker> element defines the graphics used for drawing marks on a shape.
   */
  constructor();

  /**
   * Named value for markerunits unknown on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKERUNITS_UNKNOWN` to avoid depending on the numeric code.
   */
  static SVG_MARKERUNITS_UNKNOWN: 0;

  /**
   * Named value for markerunits userspaceonuse on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKERUNITS_USERSPACEONUSE` to avoid depending on the numeric code.
   */
  static SVG_MARKERUNITS_USERSPACEONUSE: 1;

  /**
   * Named value for markerunits strokewidth on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKERUNITS_STROKEWIDTH` to avoid depending on the numeric code.
   */
  static SVG_MARKERUNITS_STROKEWIDTH: 2;

  /**
   * Named value for marker orient unknown on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_UNKNOWN` to avoid depending on the numeric code.
   */
  static SVG_MARKER_ORIENT_UNKNOWN: 0;

  /**
   * Named value for marker orient auto on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_AUTO` to avoid depending on the numeric code.
   */
  static SVG_MARKER_ORIENT_AUTO: 1;

  /**
   * Named value for marker orient angle on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_ANGLE` to avoid depending on the numeric code.
   */
  static SVG_MARKER_ORIENT_ANGLE: 2;

  /**
   * Named value for marker orient auto start reverse on `SVGMarkerElement`. Compare against `SVGMarkerElement.SVG_MARKER_ORIENT_AUTO_START_REVERSE` to avoid depending on the numeric code.
   */
  static SVG_MARKER_ORIENT_AUTO_START_REVERSE: 3;
}
