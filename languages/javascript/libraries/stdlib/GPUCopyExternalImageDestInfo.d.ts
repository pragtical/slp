/**
 * Extends `GPUTexelCopyTextureInfo` with GPU copy external image dest info behavior. Pass to `GPUQueue.copyExternalImageToTexture()`.
 */
declare class GPUCopyExternalImageDestInfo extends GPUTexelCopyTextureInfo {

  /**
   * An enumerated value describing the color space and encoding used to encode data into the destination texture. Possible values are `"srgb"` and `"display-p3"`. If omitted, `colorSpace` defaults to `"srgb"`.
   */
  colorSpace: PredefinedColorSpace;

  /**
   * A boolean. If set to `true`, the image data written into the texture will have its RGB channels premultiplied by the alpha channel. If omitted, `premultipliedAlpha` defaults to `false`.
   */
  premultipliedAlpha: boolean;
}
