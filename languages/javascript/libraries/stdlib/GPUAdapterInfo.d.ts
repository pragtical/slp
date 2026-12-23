/**
 * The **`GPUAdapterInfo`** interface of the WebGPU API contains identifying information about a GPUAdapter. Available only in secure contexts.
 */
declare class GPUAdapterInfo {

  /**
   * The **`architecture`** read-only property of the GPUAdapterInfo interface returns the name of the family or class of GPUs the adapter belongs to, or an empty string if it is not available.
   */
  architecture: string;

  /**
   * The **`description`** read-only property of the GPUAdapterInfo interface returns a human-readable string describing the adapter, or an empty string if it is not available.
   */
  description: string;

  /**
   * The **`device`** read-only property of the GPUAdapterInfo interface returns a vendor-specific identifier for the adapter, or an empty string if it is not available.
   */
  device: string;

  /**
   * The **`isFallbackAdapter`** read-only property of the GPUAdapterInfo interface returns true if the adapter is a fallback adapter, and false if not.
   */
  isFallbackAdapter: boolean;

  /**
   * The **`subgroupMaxSize`** read-only property of the GPUAdapterInfo interface returns the maximum supported subgroup size for the GPUAdapter. This can be used along with the subgroups feature.
   */
  subgroupMaxSize: number;

  /**
   * The **`subgroupMinSize`** read-only property of the GPUAdapterInfo interface returns the minimum supported subgroup size for the GPUAdapter. This can be used along with the subgroups feature.
   */
  subgroupMinSize: number;

  /**
   * The **`vendor`** read-only property of the GPUAdapterInfo interface returns the name of the adapter vendor, or an empty string if it is not available.
   */
  vendor: string;

  /**
   * Prototype shared by instances of `GPUAdapterInfo`. Use it to inspect the instance API.
   */
  static prototype: GPUAdapterInfo;

  /**
   * Construct an instance with `new GPUAdapterInfo()`.
   *
   * The **`GPUAdapterInfo`** interface of the WebGPU API contains identifying information about a GPUAdapter. Available only in secure contexts.
   */
  constructor();
}
