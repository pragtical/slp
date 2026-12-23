/**
 * The **`WheelEvent`** interface represents events that occur due to the user moving a mouse wheel or similar input device.
 */
declare class WheelEvent extends MouseEvent {

  /**
   * The **`WheelEvent.deltaMode`** read-only property returns an unsigned long representing the unit of the delta values scroll amount. Permitted values are:
   */
  deltaMode: number;

  /**
   * The **`WheelEvent.deltaX`** read-only property is a double representing the horizontal scroll amount in the WheelEvent.deltaMode unit.
   */
  deltaX: number;

  /**
   * The **`WheelEvent.deltaY`** read-only property is a double representing the vertical scroll amount in the WheelEvent.deltaMode unit.
   */
  deltaY: number;

  /**
   * The **`WheelEvent.deltaZ`** read-only property is a double representing the scroll amount along the z-axis, in the WheelEvent.deltaMode unit.
   */
  deltaZ: number;

  /**
   * Named value for delta pixel on `WheelEvent`. Compare against `WheelEvent.DOM_DELTA_PIXEL` to avoid depending on the numeric code.
   */
  DOM_DELTA_PIXEL: 0x00;

  /**
   * Named value for delta line on `WheelEvent`. Compare against `WheelEvent.DOM_DELTA_LINE` to avoid depending on the numeric code.
   */
  DOM_DELTA_LINE: 0x01;

  /**
   * Named value for delta page on `WheelEvent`. Compare against `WheelEvent.DOM_DELTA_PAGE` to avoid depending on the numeric code.
   */
  DOM_DELTA_PAGE: 0x02;

  /**
   * Prototype shared by instances of `WheelEvent`. Use it to inspect the instance API.
   */
  static prototype: WheelEvent;

  /**
   * Construct an instance with `new WheelEvent(type, eventInitDict)`.
   *
   * The **`WheelEvent`** interface represents events that occur due to the user moving a mouse wheel or similar input device.
   */
  constructor(type: string, eventInitDict?: WheelEventInit);

  /**
   * Named value for delta pixel on `WheelEvent`. Compare against `WheelEvent.DOM_DELTA_PIXEL` to avoid depending on the numeric code.
   */
  static DOM_DELTA_PIXEL: 0x00;

  /**
   * Named value for delta line on `WheelEvent`. Compare against `WheelEvent.DOM_DELTA_LINE` to avoid depending on the numeric code.
   */
  static DOM_DELTA_LINE: 0x01;

  /**
   * Named value for delta page on `WheelEvent`. Compare against `WheelEvent.DOM_DELTA_PAGE` to avoid depending on the numeric code.
   */
  static DOM_DELTA_PAGE: 0x02;
}
