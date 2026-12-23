/**
 * Pass an options object to `new DeviceMotionEvent()`. Supported fields include `acceleration`, `accelerationIncludingGravity`, `interval` and `rotationRate`.
 */
declare class DeviceMotionEventInit extends EventInit {

  /**
   * A `DeviceMotionEventAcceleration` object giving the acceleration of the device on the three axis X, Y and Z. Acceleration is expressed in m/s². If not specified, every properties in the object will be `null`.
   */
  acceleration: DeviceMotionEventAccelerationInit;

  /**
   * A `DeviceMotionEventAcceleration` object giving the acceleration of the device on the three axis X, Y and Z with the effect of gravity. Acceleration is expressed in m/s². If not specified, every properties in the object will be `null`.
   */
  accelerationIncludingGravity: DeviceMotionEventAccelerationInit;

  /**
   * A number representing the interval of time, in milliseconds, at which data is obtained from the device. It defaults to `0`.
   */
  interval: number;

  /**
   * A `DeviceMotionEventRotationRate` object giving the rate of change of the device's orientation on the three orientation axis alpha, beta and gamma. Rotation rate is express in degrees per seconds. If not specified, every properties in the object will be `null`.
   */
  rotationRate: DeviceMotionEventRotationRateInit;
}
