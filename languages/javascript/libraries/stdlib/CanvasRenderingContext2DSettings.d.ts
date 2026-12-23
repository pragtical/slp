/**
 * Options for canvas rendering context2 d. Pass to `HTMLCanvasElement.getContext()`. Supported fields include `alpha`, `colorSpace`, `desynchronized` and `willReadFrequently`.
 */
declare class CanvasRenderingContext2DSettings {

  /**
   * A boolean value that indicates if the canvas contains an alpha buffer.
   */
  alpha: boolean;

  /**
   * Specifies the color space of the image data. Can be set to `"srgb"` for the sRGB color space or `"display-p3"` for the display-p3 color space.
   */
  colorSpace: PredefinedColorSpace;

  /**
   * A boolean value that hints the user agent to reduce the latency by desynchronizing the canvas paint cycle from the event loop.
   */
  desynchronized: boolean;

  /**
   * A boolean value that indicates whether or not a lot of read-back operations are planned. This will force the use of a software (instead of hardware accelerated) 2D canvas and can save memory when calling `getImageData()` frequently.
   */
  willReadFrequently: boolean;
}
