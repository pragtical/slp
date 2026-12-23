/**
 * The **`GPUError`** interface of the WebGPU API is the base interface for errors surfaced by GPUDevice.popErrorScope and the uncapturederror event. Available only in secure contexts.
 */
declare class GPUError {

  /**
   * The **`message`** read-only property of the GPUError interface provides a human-readable message that explains why the error occurred.
   */
  message: string;

  /**
   * Prototype shared by instances of `GPUError`. Use it to inspect the instance API.
   */
  static prototype: GPUError;

  /**
   * Construct an instance with `new GPUError()`.
   *
   * The **`GPUError`** interface of the WebGPU API is the base interface for errors surfaced by GPUDevice.popErrorScope and the uncapturederror event. Available only in secure contexts.
   */
  constructor();
}
