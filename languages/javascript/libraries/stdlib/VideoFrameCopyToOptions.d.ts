/**
 * Options for video frame copy to. Pass to `VideoFrame.allocationSize()` and `VideoFrame.copyTo()`. Supported fields include `colorSpace`, `format`, `layout` and `rect`.
 */
declare class VideoFrameCopyToOptions {

  /**
   * Specifies the color space of the pixel data in the `destination`. Can be set to `"srgb"` for the sRGB color space or `"display-p3"` for the display-p3 color space. Only applicable for RGB pixel formats. If unspecified, `"srgb` will be used.
   */
  colorSpace: PredefinedColorSpace;

  /**
   * A pixel format for the pixel data in the `destination`. Can be set to `"RGBA"`, `"RGBX"`, `"BGRA"`, `"BGRX"`. If unspecified, the `format` will be used.
   */
  format: VideoPixelFormat;

  /**
   * Optional layout for `VideoFrameCopyToOptions`. Pass to `VideoFrame.allocationSize()` and `VideoFrame.copyTo()`.
   */
  layout: PlaneLayout[];

  /**
   * Optional rect for `VideoFrameCopyToOptions`. Pass to `VideoFrame.allocationSize()` and `VideoFrame.copyTo()`.
   */
  rect: DOMRectInit;
}
