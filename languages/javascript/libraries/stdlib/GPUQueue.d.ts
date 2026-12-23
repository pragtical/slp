/**
 * The **`GPUQueue`** interface of the WebGPU API controls execution of encoded commands on the GPU. Available only in secure contexts.
 */
declare class GPUQueue extends GPUObjectBase {

  /**
   * The **`copyExternalImageToTexture()`** method of the GPUQueue interface copies a snapshot taken from a source image, video, or canvas into a given GPUTexture.
   */
  copyExternalImageToTexture(source: GPUCopyExternalImageSourceInfo, destination: GPUCopyExternalImageDestInfo, copySize: GPUExtent3D): void;

  /**
   * The **`onSubmittedWorkDone()`** method of the GPUQueue interface returns a Promise that resolves when all the work submitted to the GPU via this GPUQueue at the point the method is called has been processed.
   */
  onSubmittedWorkDone(): Promise<void>;

  /**
   * The **`submit()`** method of the GPUQueue interface schedules the execution of command buffers represented by one or more GPUCommandBuffer objects by the GPU.
   */
  submit(commandBuffers: GPUCommandBuffer[]): void;

  /**
   * The **`writeBuffer()`** method of the GPUQueue interface writes a provided data source into a given GPUBuffer.
   */
  writeBuffer(buffer: GPUBuffer, bufferOffset: GPUSize64, data: AllowSharedBufferSource, dataOffset?: GPUSize64, size?: GPUSize64): void;

  /**
   * The **`writeTexture()`** method of the GPUQueue interface writes a provided data source into a given GPUTexture.
   */
  writeTexture(destination: GPUTexelCopyTextureInfo, data: AllowSharedBufferSource, dataLayout: GPUTexelCopyBufferLayout, size: GPUExtent3D): void;

  /**
   * The **`copyExternalImageToTexture()`** method of the GPUQueue interface copies a snapshot taken from a source image, video, or canvas into a given GPUTexture.
   */
  copyExternalImageToTexture(source: GPUCopyExternalImageSourceInfo, destination: GPUCopyExternalImageDestInfo, copySize: Iterable<GPUIntegerCoordinate>): void;

  /**
   * The **`submit()`** method of the GPUQueue interface schedules the execution of command buffers represented by one or more GPUCommandBuffer objects by the GPU.
   */
  submit(commandBuffers: Iterable<GPUCommandBuffer>): void;

  /**
   * The **`writeTexture()`** method of the GPUQueue interface writes a provided data source into a given GPUTexture.
   */
  writeTexture(destination: GPUTexelCopyTextureInfo, data: AllowSharedBufferSource, dataLayout: GPUTexelCopyBufferLayout, size: Iterable<GPUIntegerCoordinate>): void;

  /**
   * Prototype shared by instances of `GPUQueue`. Use it to inspect the instance API.
   */
  static prototype: GPUQueue;

  /**
   * Construct an instance with `new GPUQueue()`.
   *
   * The **`GPUQueue`** interface of the WebGPU API controls execution of encoded commands on the GPU. Available only in secure contexts.
   */
  constructor();
}
