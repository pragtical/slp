/**
 * The **`GPUCanvasContext`** interface of the WebGPU API represents the WebGPU rendering context of a <canvas> element, returned via an HTMLCanvasElement.getContext() call with a contextType of "webgpu". Available only in secure contexts.
 */
declare class GPUCanvasContext {

  /**
   * The **`canvas`** read-only property of the GPUCanvasContext interface returns a reference to the canvas that the context was created from.
   */
  canvas: HTMLCanvasElement | OffscreenCanvas;

  /**
   * The **`configure()`** method of the GPUCanvasContext interface configures the context to use for rendering with a given GPUDevice. When called the canvas will initially be cleared to transparent black.
   */
  configure(configuration: GPUCanvasConfiguration): void;

  /**
   * The **`getConfiguration()`** method of the GPUCanvasContext interface returns the current configuration set for the context.
   */
  getConfiguration(): GPUCanvasConfiguration | null;

  /**
   * The **`getCurrentTexture()`** method of the GPUCanvasContext interface returns the next GPUTexture to be composited to the document by the canvas context.
   */
  getCurrentTexture(): GPUTexture;

  /**
   * The **`unconfigure()`** method of the GPUCanvasContext interface removes any previously-set context configuration, and destroys any textures returned via getCurrentTexture() while the canvas context was configured.
   */
  unconfigure(): void;

  /**
   * Prototype shared by instances of `GPUCanvasContext`. Use it to inspect the instance API.
   */
  static prototype: GPUCanvasContext;

  /**
   * Construct an instance with `new GPUCanvasContext()`.
   *
   * The **`GPUCanvasContext`** interface of the WebGPU API represents the WebGPU rendering context of a <canvas> element, returned via an HTMLCanvasElement.getContext() call with a contextType of "webgpu". Available only in secure contexts.
   */
  constructor();
}
