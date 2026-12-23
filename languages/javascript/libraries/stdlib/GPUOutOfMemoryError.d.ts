/**
 * The **`GPUOutOfMemoryError`** interface of the WebGPU API describes an out-of-memory (oom) error indicating that there was not enough free memory to complete the requested operation. Available only in secure contexts.
 */
declare class GPUOutOfMemoryError extends GPUError {

  /**
   * Prototype shared by instances of `GPUOutOfMemoryError`. Use it to inspect the instance API.
   */
  static prototype: GPUOutOfMemoryError;

  /**
   * Construct an instance with `new GPUOutOfMemoryError(message)`.
   *
   * The **`GPUOutOfMemoryError`** interface of the WebGPU API describes an out-of-memory (oom) error indicating that there was not enough free memory to complete the requested operation. Available only in secure contexts.
   */
  constructor(message: string);
}
