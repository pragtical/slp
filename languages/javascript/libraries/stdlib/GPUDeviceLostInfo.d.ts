/**
 * The **`GPUDeviceLostInfo`** interface of the WebGPU API represents the object returned when the GPUDevice.lost Promise resolves. This provides information as to why a device has been lost. Available only in secure contexts.
 */
declare class GPUDeviceLostInfo {

  /**
   * The **`message`** read-only property of the GPUDeviceLostInfo interface provides a human-readable message that explains why the device was lost.
   */
  message: string;

  /**
   * The **`reason`** read-only property of the GPUDeviceLostInfo interface defines the reason the device was lost in a machine-readable way.
   */
  reason: GPUDeviceLostReason;

  /**
   * Prototype shared by instances of `GPUDeviceLostInfo`. Use it to inspect the instance API.
   */
  static prototype: GPUDeviceLostInfo;

  /**
   * Construct an instance with `new GPUDeviceLostInfo()`.
   *
   * The **`GPUDeviceLostInfo`** interface of the WebGPU API represents the object returned when the GPUDevice.lost Promise resolves. This provides information as to why a device has been lost. Available only in secure contexts.
   */
  constructor();
}
