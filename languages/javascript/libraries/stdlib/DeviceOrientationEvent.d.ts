/**
 * The **`DeviceOrientationEvent`** interface of the Device Orientation Events provides web developers with information from the physical orientation of the device running the web page. Available only in secure contexts.
 */
declare class DeviceOrientationEvent extends Event {

  /**
   * The **`absolute`** read-only property of the DeviceOrientationEvent interface indicates whether or not the device is providing orientation data absolutely (that is, in reference to the Earth's coordinate frame) or using some arbitrary frame determined by the device. See Orientation and motion data explained for details.
   */
  absolute: boolean;

  /**
   * The **`alpha`** read-only property of the DeviceOrientationEvent interface returns the rotation of the device around the Z axis; that is, the number of degrees by which the device is being twisted around the center of the screen. See Orientation and motion data explained for details.
   */
  alpha: number | null;

  /**
   * The **`beta`** read-only property of the DeviceOrientationEvent interface returns the rotation of the device around the X axis; that is, the number of degrees, ranged between -180 and 180, by which the device is tipped forward or backward. See Orientation and motion data explained for details.
   */
  beta: number | null;

  /**
   * The **`gamma`** read-only property of the DeviceOrientationEvent interface returns the rotation of the device around the Y axis; that is, the number of degrees, ranged between -90 and 90, by which the device is tilted left or right. See Orientation and motion data explained for details.
   */
  gamma: number | null;

  /**
   * Prototype shared by instances of `DeviceOrientationEvent`. Use it to inspect the instance API.
   */
  static prototype: DeviceOrientationEvent;

  /**
   * Construct an instance with `new DeviceOrientationEvent(type, eventInitDict)`.
   *
   * The **`DeviceOrientationEvent`** interface of the Device Orientation Events provides web developers with information from the physical orientation of the device running the web page. Available only in secure contexts.
   */
  constructor(type: string, eventInitDict?: DeviceOrientationEventInit);
}
