/**
 * Options for GPU texture. Pass to `GPUDevice.createTexture()`. Include `format`, `size` and `usage`.
 */
declare class GPUTextureDescriptor extends GPUObjectDescriptorBase {

  /**
   * Set the initial `dimension` value for `GPUTexture`. The `dimension` read-only property of the `GPUTexture` interface represents the dimension of the set of texels for each `GPUTexture` subresource.
   */
  dimension: GPUTextureDimension;

  /**
   * Set the initial `format` value for `GPUTexture`. The `format` read-only property of the `GPUTexture` interface represents the format of the `GPUTexture`.
   */
  format: GPUTextureFormat;

  /**
   * Set the initial `mipLevelCount` value for `GPUTexture`. The `mipLevelCount` read-only property of the `GPUTexture` interface represents the number of mip levels of the `GPUTexture`.
   */
  mipLevelCount: GPUIntegerCoordinate;

  /**
   * Set the initial `sampleCount` value for `GPUTexture`. The `sampleCount` read-only property of the `GPUTexture` interface represents the sample count of the `GPUTexture`.
   */
  sampleCount: GPUSize32;

  /**
   * An object or array specifying the width, height, and depth/array layer count of the texture. The width value must always be specified, while the height and depth/array layer count values are optional and will default to 1 if omitted.
   */
  size: GPUExtent3D;

  /**
   * Set the initial `usage` value for `GPUTexture`. The `usage` read-only property of the `GPUTexture` interface is the `bitwise flags` representing the allowed usages of the `GPUTexture`.
   */
  usage: GPUTextureUsageFlags;

  /**
   * An array of enumerated values specifying other texture formats permitted when calling `GPUTexture.createView()` on this texture, in addition to the texture format specified in its `format` value.
   */
  viewFormats: GPUTextureFormat[];
}
