/**
 * The **`GPUSupportedFeatures`** interface of the WebGPU API is a Set-like object that describes additional functionality supported by a GPUAdapter. Available only in secure contexts.
 */
declare class GPUSupportedFeatures extends ReadonlySet {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: string, key: string, parent: GPUSupportedFeatures) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `GPUSupportedFeatures`. Use it to inspect the instance API.
   */
  static prototype: GPUSupportedFeatures;

  /**
   * Construct an instance with `new GPUSupportedFeatures()`.
   *
   * The **`GPUSupportedFeatures`** interface of the WebGPU API is a Set-like object that describes additional functionality supported by a GPUAdapter. Available only in secure contexts.
   */
  constructor();
}
