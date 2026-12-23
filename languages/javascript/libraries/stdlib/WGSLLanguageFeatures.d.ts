/**
 * The **`WGSLLanguageFeatures`** interface of the WebGPU API is a setlike object that reports the WGSL language extensions supported by the WebGPU implementation. Available only in secure contexts.
 */
declare class WGSLLanguageFeatures extends ReadonlySet {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: string, key: string, parent: WGSLLanguageFeatures) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `WGSLLanguageFeatures`. Use it to inspect the instance API.
   */
  static prototype: WGSLLanguageFeatures;

  /**
   * Construct an instance with `new WGSLLanguageFeatures()`.
   *
   * The **`WGSLLanguageFeatures`** interface of the WebGPU API is a setlike object that reports the WGSL language extensions supported by the WebGPU implementation. Available only in secure contexts.
   */
  constructor();
}
