/**
 * Options for GPU compute pass. Pass to `GPUCommandEncoder.beginComputePass()`. Supported fields include `timestampWrites`.
 */
declare class GPUComputePassDescriptor extends GPUObjectDescriptorBase {

  /**
   * Optional timestamp writes for `GPUComputePassDescriptor`. Pass to `GPUCommandEncoder.beginComputePass()`.
   */
  timestampWrites: GPUComputePassTimestampWrites;
}
