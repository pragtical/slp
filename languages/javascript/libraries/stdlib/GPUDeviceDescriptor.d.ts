/**
 * Options for GPU device. Pass to `GPUAdapter.requestDevice()`. Supported fields include `defaultQueue`, `requiredFeatures` and `requiredLimits`.
 */
declare class GPUDeviceDescriptor extends GPUObjectDescriptorBase {

  /**
   * An object that provides information for the device's default `GPUQueue` (as returned by `GPUDevice.queue`). This object has a single property — `label` — which provides the default queue with a `label` value. If no value is provided, this defaults to an empty object, and the default queue's label will be an empty string.
   */
  defaultQueue: GPUQueueDescriptor;

  /**
   * An array of strings representing additional functionality that you want supported by the returned `GPUDevice`. The `requestDevice()` call will fail if the `GPUAdapter` cannot provide these features. See `GPUSupportedFeatures` for a full list of possible features. This defaults to an empty array if no value is provided.
   */
  requiredFeatures: GPUFeatureName[];

  /**
   * An object containing properties representing the limits that you want supported by the returned `GPUDevice`. The `requestDevice()` call will fail if the `GPUAdapter` cannot provide these limits. Each key with a non-`undefined` value must be the name of a member of `GPUSupportedLimits`.
   */
  requiredLimits: Record<string, GPUSize64 | undefined>;
}
