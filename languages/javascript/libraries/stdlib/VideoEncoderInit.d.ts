/**
 * Pass an options object to `new VideoEncoder()`. Include `error` and `output`.
 */
declare class VideoEncoderInit {

  /**
   * A callback which takes an `Error` object as its only argument.
   */
  error: WebCodecsErrorCallback;

  /**
   * A callback which takes a `VideoFrame` object as its only argument.
   */
  output: EncodedVideoChunkOutputCallback;
}
