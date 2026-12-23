/**
 * Options for GPU buffer. Pass to `GPUDevice.createBuffer()`. Include `size` and `usage`.
 */
declare class GPUBufferDescriptor extends GPUObjectDescriptorBase {

  /**
   * A boolean. If set to `true`, the buffer will be mapped upon creation, meaning that you can set the values inside the buffer immediately by calling `GPUBuffer.getMappedRange()`. The default value is `false`.
   */
  mappedAtCreation: boolean;

  /**
   * Set the initial `size` value for `GPUBuffer`. The `size` read-only property of the `GPUBuffer` interface represents the length of the `GPUBuffer`'s memory allocation, in bytes.
   */
  size: GPUSize64;

  /**
   * Set the initial `usage` value for `GPUBuffer`. The `usage` read-only property of the `GPUBuffer` interface contains the `bitwise flags` representing the allowed usages of the `GPUBuffer`.
   */
  usage: GPUBufferUsageFlags;
}
