/**
 * The **`GPU`** interface of the WebGPU API is the starting point for using WebGPU. It can be used to return a GPUAdapter from which you can request devices, configure features and limits, and more. Available only in secure contexts.
 */
declare class GPU {

  /**
   * The **`wgslLanguageFeatures`** read-only property of the GPU interface returns a WGSLLanguageFeatures object that reports the WGSL language extensions supported by the WebGPU implementation.
   */
  wgslLanguageFeatures: WGSLLanguageFeatures;

  /**
   * The **`getPreferredCanvasFormat()`** method of the GPU interface returns the optimal canvas texture format for displaying 8-bit depth, standard dynamic range content on the current system.
   */
  getPreferredCanvasFormat(): GPUTextureFormat;

  /**
   * The **`requestAdapter()`** method of the GPU interface returns a Promise that fulfills with a GPUAdapter object instance. From this you can request a GPUDevice, adapter info, features, and limits.
   */
  requestAdapter(options?: GPURequestAdapterOptions): Promise<GPUAdapter | null>;

  /**
   * Prototype shared by instances of `GPU`. Use it to inspect the instance API.
   */
  static prototype: GPU;

  /**
   * Construct an instance with `new GPU()`.
   *
   * The **`GPU`** interface of the WebGPU API is the starting point for using WebGPU. It can be used to return a GPUAdapter from which you can request devices, configure features and limits, and more. Available only in secure contexts.
   */
  constructor();
}
