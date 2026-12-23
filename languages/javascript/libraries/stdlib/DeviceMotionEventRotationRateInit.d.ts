/**
 * Options for device motion event rotation rate. Supported fields include `alpha`, `beta` and `gamma`.
 */
declare class DeviceMotionEventRotationRateInit {

  /**
   * Set the initial `alpha` value for `DeviceMotionEventRotationRate`. The `alpha` read-only property of the `DeviceMotionEventRotationRate` interface indicates the rate of rotation around the Z axis, in degrees per second.
   */
  alpha: number | null;

  /**
   * Set the initial `beta` value for `DeviceMotionEventRotationRate`. The `beta` read-only property of the `DeviceMotionEventRotationRate` interface indicates the rate of rotation around the X axis, in degrees per second.
   */
  beta: number | null;

  /**
   * Set the initial `gamma` value for `DeviceMotionEventRotationRate`. The `gamma` read-only property of the `DeviceMotionEventRotationRate` interface indicates the rate of rotation around the Y axis, in degrees per second.
   */
  gamma: number | null;
}
