/**
 * The **`GPUTexture`** interface of the WebGPU API represents a container used to store 1D, 2D, or 3D arrays of data, such as images, to use in GPU rendering operations. Available only in secure contexts.
 */
declare class GPUTexture extends GPUObjectBase {

  /**
   * The **`depthOrArrayLayers`** read-only property of the GPUTexture interface represents the depth or layer count of the GPUTexture.
   */
  depthOrArrayLayers: GPUIntegerCoordinateOut;

  /**
   * The **`dimension`** read-only property of the GPUTexture interface represents the dimension of the set of texels for each GPUTexture subresource.
   */
  dimension: GPUTextureDimension;

  /**
   * The **`format`** read-only property of the GPUTexture interface represents the format of the GPUTexture.
   */
  format: GPUTextureFormat;

  /**
   * The **`height`** read-only property of the GPUTexture interface represents the height of the GPUTexture.
   */
  height: GPUIntegerCoordinateOut;

  /**
   * The **`mipLevelCount`** read-only property of the GPUTexture interface represents the number of mip levels of the GPUTexture.
   */
  mipLevelCount: GPUIntegerCoordinateOut;

  /**
   * The **`sampleCount`** read-only property of the GPUTexture interface represents the sample count of the GPUTexture.
   */
  sampleCount: GPUSize32Out;

  /**
   * The **`usage`** read-only property of the GPUTexture interface is the bitwise flags representing the allowed usages of the GPUTexture.
   */
  usage: GPUFlagsConstant;

  /**
   * The **`width`** read-only property of the GPUTexture interface represents the width of the GPUTexture.
   */
  width: GPUIntegerCoordinateOut;

  /**
   * The **`createView()`** method of the GPUTexture interface creates a GPUTextureView representing a specific view of the GPUTexture.
   */
  createView(descriptor?: GPUTextureViewDescriptor): GPUTextureView;

  /**
   * The **`destroy()`** method of the GPUTexture interface destroys the GPUTexture.
   */
  destroy(): void;

  /**
   * Prototype shared by instances of `GPUTexture`. Use it to inspect the instance API.
   */
  static prototype: GPUTexture;

  /**
   * Construct an instance with `new GPUTexture()`.
   *
   * The **`GPUTexture`** interface of the WebGPU API represents a container used to store 1D, 2D, or 3D arrays of data, such as images, to use in GPU rendering operations. Available only in secure contexts.
   */
  constructor();
}
