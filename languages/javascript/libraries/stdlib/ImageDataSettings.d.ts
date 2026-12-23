/**
 * Options for image data. Pass to `CanvasImageData.createImageData()` and `CanvasImageData.getImageData()`. Supported fields include `colorSpace` and `pixelFormat`.
 */
declare class ImageDataSettings {

  /**
   * Specifies the color space of the image data. Can be set to `"srgb"` for the sRGB color space or `"display-p3"` for the display-p3 color space.
   */
  colorSpace: PredefinedColorSpace;

  /**
   * The read-only `ImageData.pixelFormat` property is a string indicating the pixel format of the image data.
   */
  pixelFormat: ImageDataPixelFormat;
}
