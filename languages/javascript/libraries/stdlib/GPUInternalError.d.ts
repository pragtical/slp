/**
 * The **`GPUInternalError`** interface of the WebGPU API describes an application error indicating that an operation failed for a system or implementation-specific reason, even when all validation requirements were satisfied. Available only in secure contexts.
 */
declare class GPUInternalError extends GPUError {

  /**
   * Prototype shared by instances of `GPUInternalError`. Use it to inspect the instance API.
   */
  static prototype: GPUInternalError;

  /**
   * Construct an instance with `new GPUInternalError(message)`.
   *
   * The **`GPUInternalError`** interface of the WebGPU API describes an application error indicating that an operation failed for a system or implementation-specific reason, even when all validation requirements were satisfied. Available only in secure contexts.
   */
  constructor(message: string);
}
