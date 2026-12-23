/**
 * Pass an options object to `new WheelEvent()`. Supported fields include `deltaMode`, `deltaX`, `deltaY` and `deltaZ`.
 */
declare class WheelEventInit extends MouseEventInit {

  /**
   * You must check the `deltaMode` property to determine the unit of the `deltaX`, `deltaY`, and `deltaZ` values. Do not assume that those values are specified in pixels. Some browsers, for compatibility reasons, may return different units for the `delta*` values depending on whether `deltaMode` has been accessed, to accommodate for websites not explicitly checking the `deltaMode` property.
   */
  deltaMode: number;

  /**
   * A floating number representing the horizontal scroll amount in the `deltaMode` unit.
   */
  deltaX: number;

  /**
   * A floating number representing the vertical scroll amount in the `deltaMode` unit.
   */
  deltaY: number;

  /**
   * A floating number representing the scroll amount for the z-axis scroll amount in the `deltaMode` unit.
   */
  deltaZ: number;
}
