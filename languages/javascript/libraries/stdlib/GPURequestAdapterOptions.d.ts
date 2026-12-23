/**
 * Options for GPU request adapter. Pass to `GPU.requestAdapter()`. Supported fields include `forceFallbackAdapter` and `powerPreference`.
 */
declare class GPURequestAdapterOptions {

  /**
   * Optional force fallback adapter for `GPURequestAdapterOptions`. Pass to `GPU.requestAdapter()`.
   */
  forceFallbackAdapter: boolean;

  /**
   * Optional power preference for `GPURequestAdapterOptions`. Pass to `GPU.requestAdapter()`.
   */
  powerPreference: GPUPowerPreference;
}
