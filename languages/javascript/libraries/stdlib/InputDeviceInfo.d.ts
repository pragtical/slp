/**
 * The **`InputDeviceInfo`** interface of the Media Capture and Streams API gives access to the capabilities of the input device that it represents. Available only in secure contexts.
 */
declare class InputDeviceInfo extends MediaDeviceInfo {

  /**
   * The **`getCapabilities()`** method of the InputDeviceInfo interface returns a MediaTrackCapabilities object describing the primary audio or video track of the device's MediaStream.
   */
  getCapabilities(): MediaTrackCapabilities;

  /**
   * Prototype shared by instances of `InputDeviceInfo`. Use it to inspect the instance API.
   */
  static prototype: InputDeviceInfo;

  /**
   * Construct an instance with `new InputDeviceInfo()`.
   *
   * The **`InputDeviceInfo`** interface of the Media Capture and Streams API gives access to the capabilities of the input device that it represents. Available only in secure contexts.
   */
  constructor();
}
