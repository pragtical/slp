/**
 * The **`GPUUncapturedErrorEvent`** interface of the WebGPU API is the event object type for the GPUDevice uncapturederror event, used for telemetry and to report unexpected errors. Available only in secure contexts.
 */
declare class GPUUncapturedErrorEvent extends Event {

  /**
   * The **`error`** read-only property of the GPUUncapturedErrorEvent interface is a GPUError object instance providing access to the details of the error.
   */
  error: GPUError;

  /**
   * Prototype shared by instances of `GPUUncapturedErrorEvent`. Use it to inspect the instance API.
   */
  static prototype: GPUUncapturedErrorEvent;

  /**
   * Construct an instance with `new GPUUncapturedErrorEvent(type, gpuUncapturedErrorEventInitDict)`.
   *
   * The **`GPUUncapturedErrorEvent`** interface of the WebGPU API is the event object type for the GPUDevice uncapturederror event, used for telemetry and to report unexpected errors. Available only in secure contexts.
   */
  constructor(type: string, gpuUncapturedErrorEventInitDict: GPUUncapturedErrorEventInit);
}
