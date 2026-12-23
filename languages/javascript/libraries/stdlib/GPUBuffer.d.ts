/**
 * The **`GPUBuffer`** interface of the WebGPU API represents a block of memory that can be used to store raw data to use in GPU operations. Available only in secure contexts.
 */
declare class GPUBuffer extends GPUObjectBase {

  /**
   * The **`mapState`** read-only property of the GPUBuffer interface represents the mapped state of the GPUBuffer.
   */
  mapState: GPUBufferMapState;

  /**
   * The **`size`** read-only property of the GPUBuffer interface represents the length of the GPUBuffer's memory allocation, in bytes.
   */
  size: GPUSize64Out;

  /**
   * The **`usage`** read-only property of the GPUBuffer interface contains the bitwise flags representing the allowed usages of the GPUBuffer.
   */
  usage: GPUFlagsConstant;

  /**
   * The **`destroy()`** method of the GPUBuffer interface destroys the GPUBuffer.
   */
  destroy(): void;

  /**
   * The **`getMappedRange()`** method of the GPUBuffer interface returns an ArrayBuffer containing the mapped contents of the GPUBuffer in the specified range.
   */
  getMappedRange(offset?: GPUSize64, size?: GPUSize64): ArrayBuffer;

  /**
   * The **`mapAsync()`** method of the GPUBuffer interface maps the specified range of the GPUBuffer. It returns a Promise that resolves when the GPUBuffer's content is ready to be accessed. While the GPUBuffer is mapped it cannot be used in any GPU commands.
   */
  mapAsync(mode: GPUMapModeFlags, offset?: GPUSize64, size?: GPUSize64): Promise<void>;

  /**
   * The **`unmap()`** method of the GPUBuffer interface unmaps the mapped range of the GPUBuffer, making its contents available for use by the GPU again after it has previously been mapped with GPUBuffer.mapAsync() (the GPU cannot access a mapped GPUBuffer).
   */
  unmap(): void;

  /**
   * Prototype shared by instances of `GPUBuffer`. Use it to inspect the instance API.
   */
  static prototype: GPUBuffer;

  /**
   * Construct an instance with `new GPUBuffer()`.
   *
   * The **`GPUBuffer`** interface of the WebGPU API represents a block of memory that can be used to store raw data to use in GPU operations. Available only in secure contexts.
   */
  constructor();
}
