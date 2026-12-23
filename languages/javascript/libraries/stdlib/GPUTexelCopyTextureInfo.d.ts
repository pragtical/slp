/**
 * GPU texel copy texture info interface. Pass to `GPUQueue.writeTexture()` and `GPUCommandEncoder.copyBufferToTexture()`.
 */
declare class GPUTexelCopyTextureInfo {

  /**
   * Aspect reported in `GPUTexelCopyTextureInfo`. Check whether the value is available before using it.
   */
  aspect: GPUTextureAspect;

  /**
   * A number representing the mip-map level of the texture to write the data to. If omitted, `mipLevel` defaults to 0.
   */
  mipLevel: GPUIntegerCoordinate;

  /**
   * An object or array specifying the origin of the copy — the minimum corner of the texture region to write the data to. Together with `size`, this defines the full extent of the region to copy to. The `x`, `y`, and `z` values default to 0 if any of all of `origin` is omitted.
   */
  origin: GPUOrigin3D;

  /**
   * A `GPUTexture` object representing the texture to write the data to.
   */
  texture: GPUTexture;
}
