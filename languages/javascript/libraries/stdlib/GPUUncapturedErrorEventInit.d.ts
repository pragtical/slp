/**
 * Pass an options object to `new GPUUncapturedErrorEvent()`. Include `error`.
 */
declare class GPUUncapturedErrorEventInit extends EventInit {

  /**
   * A `GPUError` object instance providing access to the details of the error.
   */
  error: GPUError;
}
