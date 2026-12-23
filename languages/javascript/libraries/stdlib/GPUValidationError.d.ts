/**
 * The **`GPUValidationError`** interface of the WebGPU API describes an application error indicating that an operation did not pass the WebGPU API's validation constraints. Available only in secure contexts.
 */
declare class GPUValidationError extends GPUError {

  /**
   * Prototype shared by instances of `GPUValidationError`. Use it to inspect the instance API.
   */
  static prototype: GPUValidationError;

  /**
   * Construct an instance with `new GPUValidationError(message)`.
   *
   * The **`GPUValidationError`** interface of the WebGPU API describes an application error indicating that an operation did not pass the WebGPU API's validation constraints. Available only in secure contexts.
   */
  constructor(message: string);
}
