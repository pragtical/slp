/**
 * Pass an options object to `new VideoFrame()`. Supported fields include `alpha`, `displayHeight`, `displayWidth` and `duration`.
 */
declare class VideoFrameInit {

  /**
   * A string, describing how the user agent should behave when dealing with alpha channels. The default value is "keep".
   */
  alpha: AlphaOption;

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
   * An integer representing the timestamp of the frame in microseconds.
   */
  timestamp: number;

  /**
   * The `visibleRect` property of the `VideoFrame` interface returns a `DOMRectReadOnly` describing the visible rectangle of pixels for this `VideoFrame`.
   */
  visibleRect: DOMRectInit;
}
