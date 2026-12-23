/**
 * The **`GPUComputePassEncoder`** interface of the WebGPU API encodes commands related to controlling the compute shader stage, as issued by a GPUComputePipeline. It forms part of the overall encoding activity of a GPUCommandEncoder. Available only in secure contexts.
 */
declare class GPUComputePassEncoder extends GPUBindingCommandsMixin,GPUDebugCommandsMixin,GPUObjectBase {

  /**
   * The **`dispatchWorkgroups()`** method of the GPUComputePassEncoder interface dispatches a specific grid of workgroups to perform the work being done by the current GPUComputePipeline (i.e., set via GPUComputePassEncoder.setPipeline()).
   */
  dispatchWorkgroups(workgroupCountX: GPUSize32, workgroupCountY?: GPUSize32, workgroupCountZ?: GPUSize32): void;

  /**
   * The **`dispatchWorkgroupsIndirect()`** method of the GPUComputePassEncoder interface dispatches a grid of workgroups, defined by the parameters of a GPUBuffer, to perform the work being done by the current GPUComputePipeline (i.e., set via GPUComputePassEncoder.setPipeline()).
   */
  dispatchWorkgroupsIndirect(indirectBuffer: GPUBuffer, indirectOffset: GPUSize64): void;

  /**
   * The **`end()`** method of the GPUComputePassEncoder interface completes recording of the current compute pass command sequence.
   */
  end(): void;

  /**
   * The **`setPipeline()`** method of the GPUComputePassEncoder interface sets the GPUComputePipeline to use for this compute pass.
   */
  setPipeline(pipeline: GPUComputePipeline): void;

  /**
   * Prototype shared by instances of `GPUComputePassEncoder`. Use it to inspect the instance API.
   */
  static prototype: GPUComputePassEncoder;

  /**
   * Construct an instance with `new GPUComputePassEncoder()`.
   *
   * The **`GPUComputePassEncoder`** interface of the WebGPU API encodes commands related to controlling the compute shader stage, as issued by a GPUComputePipeline. It forms part of the overall encoding activity of a GPUCommandEncoder. Available only in secure contexts.
   */
  constructor();
}
