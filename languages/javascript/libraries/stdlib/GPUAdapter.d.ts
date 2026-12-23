/**
 * The **`GPUAdapter`** interface of the WebGPU API represents a GPU adapter. From this you can request a GPUDevice, adapter info, features, and limits. Available only in secure contexts.
 */
declare class GPUAdapter {

  /**
   * The **`features`** read-only property of the GPUAdapter interface returns a GPUSupportedFeatures object that describes additional functionality supported by the adapter.
   */
  features: GPUSupportedFeatures;

  /**
   * The **`info`** read-only property of the GPUAdapter interface returns a GPUAdapterInfo object containing identifying information about the adapter.
   */
  info: GPUAdapterInfo;

  /**
   * The **`limits`** read-only property of the GPUAdapter interface returns a GPUSupportedLimits object that describes the limits supported by the adapter.
   */
  limits: GPUSupportedLimits;

  /**
   * The **`requestDevice()`** method of the GPUAdapter interface returns a Promise that fulfills with a GPUDevice object, which is the primary interface for communicating with the GPU.
   */
  requestDevice(descriptor?: GPUDeviceDescriptor): Promise<GPUDevice>;

  /**
   * Prototype shared by instances of `GPUAdapter`. Use it to inspect the instance API.
   */
  static prototype: GPUAdapter;

  /**
   * Construct an instance with `new GPUAdapter()`.
   *
   * The **`GPUAdapter`** interface of the WebGPU API represents a GPU adapter. From this you can request a GPUDevice, adapter info, features, and limits. Available only in secure contexts.
   */
  constructor();
}
