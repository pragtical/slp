/**
 * The **`GPUShaderModule`** interface of the WebGPU API represents an internal shader module object, a container for WGSL shader code that can be submitted to the GPU for execution by a pipeline. Available only in secure contexts.
 */
declare class GPUShaderModule extends GPUObjectBase {

  /**
   * The **`getCompilationInfo()`** method of the GPUShaderModule interface returns a Promise that fulfills with a GPUCompilationInfo object containing messages generated during the GPUShaderModule's compilation.
   */
  getCompilationInfo(): Promise<GPUCompilationInfo>;

  /**
   * Prototype shared by instances of `GPUShaderModule`. Use it to inspect the instance API.
   */
  static prototype: GPUShaderModule;

  /**
   * Construct an instance with `new GPUShaderModule()`.
   *
   * The **`GPUShaderModule`** interface of the WebGPU API represents an internal shader module object, a container for WGSL shader code that can be submitted to the GPU for execution by a pipeline. Available only in secure contexts.
   */
  constructor();
}
