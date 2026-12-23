/**
 * Options for GPU bind group layout. Pass to `GPUDevice.createBindGroupLayout()`. Include `entries`.
 */
declare class GPUBindGroupLayoutDescriptor extends GPUObjectDescriptorBase {

  /**
   * An array of entry objects, each one of which describes a single shader resource binding to be included in the `GPUBindGroupLayout`. Each entry will correspond to an entry defined in a `GPUBindGroup` (created via a `GPUDevice.createBindGroup()` call) that uses this `GPUBindGroupLayout` object as a template.
   */
  entries: GPUBindGroupLayoutEntry[];
}
