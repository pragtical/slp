/**
 * Pass an options object to `new VideoDecoder()`. Include `error` and `output`.
 */
declare class VideoDecoderInit {

  /**
   * A callback which takes an `Error` object as its only argument.
   */
  error: WebCodecsErrorCallback;

  /**
   * A callback which takes a `VideoFrame` object as its only argument.
   */
  output: VideoFrameOutputCallback;
}
