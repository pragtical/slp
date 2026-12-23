/**
 * Options for GPU canvas. Pass to `GPUCanvasContext.configure()`. Include `device` and `format`.
 */
declare class GPUCanvasConfiguration {

  /**
   * Optional alpha mode for `GPUCanvasConfiguration`. Pass to `GPUCanvasContext.configure()`.
   */
  alphaMode: GPUCanvasAlphaMode;

  /**
   * The color space that values written into textures returned by `getCurrentTexture()` should be displayed with. Possible values are `srgb` (the default) and `display-p3`.
   */
  colorSpace: PredefinedColorSpace;

  /**
   * The `GPUDevice` that the rendering information for the context will come from.
   */
  device: GPUDevice;

  /**
   * The format that textures returned by `getCurrentTexture()` will have. This can be `bgra8unorm`, `rgba8unorm`, or `rgba16float`. The optimal canvas texture format for the current system can be returned by `GPU.getPreferredCanvasFormat()`.
   */
  format: GPUTextureFormat;

  /**
   * Optional tone mapping for `GPUCanvasConfiguration`. Pass to `GPUCanvasContext.configure()`.
   */
  toneMapping: GPUCanvasToneMapping;

  /**
   * Optional usage for `GPUCanvasConfiguration`. Pass to `GPUCanvasContext.configure()`.
   */
  usage: GPUTextureUsageFlags;

  /**
   * An array of formats that views created from textures returned by `getCurrentTexture()` may use. See Texture Formats for all the possible values.
   */
  viewFormats: GPUTextureFormat[];
}
