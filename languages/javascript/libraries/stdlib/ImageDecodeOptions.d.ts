/**
 * Options for image decode. Pass to `ImageDecoder.decode()`. Supported fields include `completeFramesOnly` and `frameIndex`.
 */
declare class ImageDecodeOptions {

  /**
   * A `Boolean` defaulting to `true`.
   */
  completeFramesOnly: boolean;

  /**
   * An integer representing the index of the frame to decode. Defaults to `0` (the first frame).
   */
  frameIndex: number;
}
