/**
 * The **`VideoFrame`** interface of the Web Codecs API represents a frame of a video.
 */
declare class VideoFrame {

  /**
   * The **`codedHeight`** property of the VideoFrame interface returns the height of the VideoFrame in pixels, potentially including non-visible padding, and prior to considering potential ratio adjustments.
   */
  codedHeight: number;

  /**
   * The **`codedRect`** property of the VideoFrame interface returns a DOMRectReadOnly with the width and height matching VideoFrame.codedWidth and VideoFrame.codedHeight.
   */
  codedRect: DOMRectReadOnly | null;

  /**
   * The **`codedWidth`** property of the VideoFrame interface returns the width of the VideoFrame in pixels, potentially including non-visible padding, and prior to considering potential ratio adjustments.
   */
  codedWidth: number;

  /**
   * The **`colorSpace`** property of the VideoFrame interface returns a VideoColorSpace object representing the color space of the video.
   */
  colorSpace: VideoColorSpace;

  /**
   * The **`displayHeight`** property of the VideoFrame interface returns the height of the VideoFrame after applying aspect ratio adjustments.
   */
  displayHeight: number;

  /**
   * The **`displayWidth`** property of the VideoFrame interface returns the width of the VideoFrame after applying aspect ratio adjustments.
   */
  displayWidth: number;

  /**
   * The **`duration`** property of the VideoFrame interface returns an integer indicating the duration of the video in microseconds.
   */
  duration: number | null;

  /**
   * The **`format`** property of the VideoFrame interface returns the pixel format of the VideoFrame.
   */
  format: VideoPixelFormat | null;

  /**
   * The **`timestamp`** property of the VideoFrame interface returns an integer indicating the timestamp of the video in microseconds.
   */
  timestamp: number;

  /**
   * The **`visibleRect`** property of the VideoFrame interface returns a DOMRectReadOnly describing the visible rectangle of pixels for this VideoFrame.
   */
  visibleRect: DOMRectReadOnly | null;

  /**
   * The **`allocationSize()`** method of the VideoFrame interface returns the number of bytes required to hold the video as filtered by options passed into the method.
   */
  allocationSize(options?: VideoFrameCopyToOptions): number;

  /**
   * The **`clone()`** method of the VideoFrame interface creates a new VideoFrame object referencing the same media resource as the original.
   */
  clone(): VideoFrame;

  /**
   * The **`close()`** method of the VideoFrame interface clears all states and releases the reference to the media resource.
   */
  close(): void;

  /**
   * The **`copyTo()`** method of the VideoFrame interface copies the contents of the VideoFrame to an ArrayBuffer.
   */
  copyTo(destination: AllowSharedBufferSource, options?: VideoFrameCopyToOptions): Promise<PlaneLayout[]>;

  /**
   * Prototype shared by instances of `VideoFrame`. Use it to inspect the instance API.
   */
  static prototype: VideoFrame;

  /**
   * Construct an instance with `new VideoFrame(image, init)`.
   *
   * The **`VideoFrame`** interface of the Web Codecs API represents a frame of a video.
   */
  constructor(image: CanvasImageSource, init?: VideoFrameInit);

  /**
   * Construct an instance with `new VideoFrame(data, init)`.
   *
   * The **`VideoFrame`** interface of the Web Codecs API represents a frame of a video.
   */
  constructor(data: AllowSharedBufferSource, init: VideoFrameBufferInit);
}
