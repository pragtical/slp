/**
 * Pass an options object to `new DeviceOrientationEvent()`. Supported fields include `absolute`, `alpha`, `beta` and `gamma`.
 */
declare class DeviceOrientationEventInit extends EventInit {

  /**
   * A boolean value that indicates whether or not the device is providing orientation data absolutely.
   */
  absolute: boolean;

  /**
   * Set the initial `alpha` value for `DeviceOrientationEvent`. The `alpha` read-only property of the `DeviceOrientationEvent` interface returns the rotation of the device around the Z axis; that is, the number of degrees by which the device is being twisted around the center of the screen. See Orientation and motion data explained for details.
   */
  alpha: number | null;

  /**
   * Set the initial `beta` value for `DeviceOrientationEvent`. The `beta` read-only property of the `DeviceOrientationEvent` interface returns the rotation of the device around the X axis; that is, the number of degrees, ranged between -180 and 180, by which the device is tipped forward or backward. See Orientation and motion data explained for details.
   */
  beta: number | null;

  /**
   * Set the initial `gamma` value for `DeviceOrientationEvent`. The `gamma` read-only property of the `DeviceOrientationEvent` interface returns the rotation of the device around the Y axis; that is, the number of degrees, ranged between `-90` and `90`, by which the device is tilted left or right. See Orientation and motion data explained for details.
   */
  gamma: number | null;
}
