/**
 * Options for image bitmap. Pass to `createImageBitmap()` and `WindowOrWorkerGlobalScope.createImageBitmap()`. Supported fields include `colorSpaceConversion`, `imageOrientation`, `premultiplyAlpha` and `resizeHeight`.
 */
declare class ImageBitmapOptions {

  /**
   * Specifies whether the image should be decoded using color space conversion.
   */
  colorSpaceConversion: ColorSpaceConversion;

  /**
   * Specifies how the bitmap image should be oriented.
   */
  imageOrientation: ImageOrientation;

  /**
   * Specifies whether the bitmap's color channels should be premultiplied by the alpha channel.
   */
  premultiplyAlpha: PremultiplyAlpha;

  /**
   * A long integer that indicates the output height.
   */
  resizeHeight: number;

  /**
   * Specifies the algorithm to be used for resizing the input to match the output dimensions.
   */
  resizeQuality: ResizeQuality;

  /**
   * A long integer that indicates the output width.
   */
  resizeWidth: number;
}
