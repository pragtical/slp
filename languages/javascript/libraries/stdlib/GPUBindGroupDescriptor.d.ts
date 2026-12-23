/**
 * Options for GPU bind group. Pass to `GPUDevice.createBindGroup()`. Include `entries` and `layout`.
 */
declare class GPUBindGroupDescriptor extends GPUObjectDescriptorBase {

  /**
   * Required entries for `GPUBindGroupDescriptor`. Pass to `GPUDevice.createBindGroup()`.
   */
  entries: GPUBindGroupEntry[];

  /**
   * The `GPUBindGroupLayout` that the `entries` of this bind group will conform to.
   */
  layout: GPUBindGroupLayout;
}
