/**
 * The **`GPUPipelineError`** interface of the WebGPU API describes a pipeline failure. This is the value received when a Promise returned by a GPUDevice.createComputePipelineAsync() or GPUDevice.createRenderPipelineAsync() call rejects. Available only in secure contexts.
 */
declare class GPUPipelineError extends DOMException {

  /**
   * The **`reason`** read-only property of the GPUPipelineError interface defines the reason the pipeline creation failed in a machine-readable way.
   */
  reason: GPUPipelineErrorReason;

  /**
   * Prototype shared by instances of `GPUPipelineError`. Use it to inspect the instance API.
   */
  static prototype: GPUPipelineError;

  /**
   * Construct an instance with `new GPUPipelineError(message, options)`.
   *
   * The **`GPUPipelineError`** interface of the WebGPU API describes a pipeline failure. This is the value received when a Promise returned by a GPUDevice.createComputePipelineAsync() or GPUDevice.createRenderPipelineAsync() call rejects. Available only in secure contexts.
   */
  constructor(message: string, options: GPUPipelineErrorInit);
}
