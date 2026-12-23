/**
 * Options for video frame buffer. Include `codedHeight`, `codedWidth`, `format` and `timestamp`.
 */
declare class VideoFrameBufferInit {

  /**
   * Height of the `VideoFrame` in pixels, potentially including non-visible padding, and prior to considering potential ratio adjustments.
   */
  codedHeight: number;

  /**
   * Width of the `VideoFrame` in pixels, potentially including non-visible padding, and prior to considering potential ratio adjustments.
   */
  codedWidth: number;

  /**
   * Specifies the color space of the pixel data in the `destination`. Can be set to `"srgb"` for the sRGB color space or `"display-p3"` for the display-p3 color space. Only applicable for RGB pixel formats. If unspecified, `"srgb` will be used.
   */
  colorSpace: VideoColorSpaceInit;

  /**
   * The height of the `VideoFrame` when displayed after applying aspect ratio adjustments.
   */
  displayHeight: number;

  /**
   * The width of the `VideoFrame` when displayed after applying aspect ratio adjustments.
   */
  displayWidth: number;

  /**
   * An integer representing the duration of the frame in microseconds.
   */
  duration: number;

  /**
   * A pixel format for the pixel data in the `destination`. Can be set to `"RGBA"`, `"RGBX"`, `"BGRA"`, `"BGRX"`. If unspecified, the `format` will be used.
   */
  format: VideoPixelFormat;

  /**
   * Optional layout for `VideoFrameBufferInit`. Supply the field as `layout: PlaneLayout[]`.
   */
  layout: PlaneLayout[];

  /**
   * An integer representing the timestamp of the frame in microseconds.
   */
  timestamp: number;

  /**
   * Optional visible rect for `VideoFrameBufferInit`. Supply the field as `visibleRect: DOMRectInit`.
   */
  visibleRect: DOMRectInit;
}
