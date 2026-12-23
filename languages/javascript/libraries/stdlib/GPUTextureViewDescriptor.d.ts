/**
 * Options for GPU texture view. Pass to `GPUTexture.createView()`. Supported fields include `arrayLayerCount`, `aspect`, `baseArrayLayer` and `baseMipLevel`.
 */
declare class GPUTextureViewDescriptor extends GPUObjectDescriptorBase {

  /**
   * A number defining how many array layers are accessible to the view, starting with the `baseArrayLayer` value.
   */
  arrayLayerCount: GPUIntegerCoordinate;

  /**
   * Optional aspect for `GPUTextureViewDescriptor`. Pass to `GPUTexture.createView()`.
   */
  aspect: GPUTextureAspect;

  /**
   * A number defining the index of the first array layer accessible to the view. If omitted, `baseArrayLayer` takes a value of 0.
   */
  baseArrayLayer: GPUIntegerCoordinate;

  /**
   * A number representing the first (most detailed) mipmap level accessible to the view. If omitted, `baseMipLevel` takes a value of 0.
   */
  baseMipLevel: GPUIntegerCoordinate;

  /**
   * Optional dimension for `GPUTextureViewDescriptor`. Pass to `GPUTexture.createView()`.
   */
  dimension: GPUTextureViewDimension;

  /**
   * An enumerated value specifying the format of the texture view. See the Texture formats section of the specification for all the possible values.
   */
  format: GPUTextureFormat;

  /**
   * A number defining how many mipmap levels are accessible to the view, starting with the `baseMipLevel` value.
   */
  mipLevelCount: GPUIntegerCoordinate;

  /**
   * A set of `bitwise flags` representing a subset of the source texture's usage flags (available in the `GPUTexture.usage` property) that are compatible with the chosen view format. This can be used to restrict the allowed view usage in cases where the view format is incompatible with certain usages. The available usage flags are listed in the `GPUTexture.usage` value table.
   */
  usage: GPUTextureUsageFlags;
}
