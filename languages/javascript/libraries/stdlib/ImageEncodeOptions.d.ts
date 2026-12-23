/**
 * Options for image encode. Pass to `OffscreenCanvas.convertToBlob()`. Supported fields include `quality` and `type`.
 */
declare class ImageEncodeOptions {

  /**
   * A `Number` between `0` and `1` indicating the image quality to be used when creating images using file formats that support lossy compression (such as `image/jpeg` or `image/webp`).
   */
  quality: number;

  /**
   * A string indicating the image format.
   */
  type: string;
}
