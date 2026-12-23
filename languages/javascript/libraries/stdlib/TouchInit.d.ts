/**
 * Pass an options object to `new Touch()`. Include `identifier` and `target`.
 */
declare class TouchInit {

  /**
   * Set the initial `altitudeAngle` value for `Touch`. The `altitudeAngle` read-only property of the `Touch` interface returns the angle between a transducer (a pointer or stylus) axis and the X-Y plane of a device screen. The altitude angle describes whether the transducer is perpendicular to the screen, parallel, or at some angle in between.
   */
  altitudeAngle: number;

  /**
   * Set the initial `azimuthAngle` value for `Touch`. The `azimuthAngle` read-only property of the `Touch` interface returns the angle between the Y-Z plane and the plane containing both the transducer (pointer or stylus) axis and the Y axis. This represents the compass direction that the transducer is pointing in relative to the device surface.
   */
  azimuthAngle: number;

  /**
   * Defaults to `0`, of type `double`, that is the horizontal position of the touch on the client window of user's screen, excluding any scroll offset.
   */
  clientX: number;

  /**
   * Defaults to `0`, of type `double`, that is the vertical position of the touch on the client window of the user's screen, excluding any scroll offset.
   */
  clientY: number;

  /**
   * Defaults to `0`, of type `float`, that is the relative value of pressure applied, in the range `0` to `1`, where `0` is no pressure, and `1` is the highest level of pressure the touch device is capable of sensing; `0` if no value is known. In environments where force is known, the absolute pressure represented by the force attribute, and the sensitivity in levels of pressure, may vary.
   */
  force: number;

  /**
   * A `long` value, that is the identification number for the touch point.
   */
  identifier: number;

  /**
   * Defaults to `0`, of type `double`, that is the horizontal position of the touch on the client window of user's screen, including any scroll offset.
   */
  pageX: number;

  /**
   * Defaults to `0`, of type `double`, that is the vertical position of the touch on the client window of the user's screen, including any scroll offset.
   */
  pageY: number;

  /**
   * Defaults to `0`, of type `float`, that is the radius of the ellipse which most closely circumscribes the touching area (e.g., finger, stylus) along the axis indicated by rotationAngle, in CSS pixels of the same scale as screenX; `0` if no value is known. The value must not be negative.
   */
  radiusX: number;

  /**
   * Defaults to `0`, of type `float`, that is the radius of the ellipse which most closely circumscribes the touching area (e.g., finger, stylus) along the axis perpendicular to that indicated by rotationAngle, in CSS pixels of the same scale as screenY; `0` if no value is known. The value must not be negative.
   */
  radiusY: number;

  /**
   * Defaults to `0`, of type `float`, that is the angle (in degrees) that the ellipse described by radiusX and radiusY is rotated clockwise about its center; `0` if no value is known. The value must be greater than or equal to `0` and less than `90`. If the ellipse described by radiusX and radiusY is circular, then rotationAngle has no effect.
   */
  rotationAngle: number;

  /**
   * Defaults to `0`, of type `double`, that is the horizontal position of the touch on the user's screen.
   */
  screenX: number;

  /**
   * Defaults to `0`, of type `double`, that is the vertical position of the touch on the user's screen.
   */
  screenY: number;

  /**
   * An `EventTarget` object, the item at which the touch point started when it was first placed on the surface.
   */
  target: EventTarget;

  /**
   * Set the initial `touchType` value for `Touch`. The `touchType` read-only property of the `Touch` interface returns the type of device that triggered the touch, such as a stylus, or direct touch from a finger.
   */
  touchType: TouchType;
}
