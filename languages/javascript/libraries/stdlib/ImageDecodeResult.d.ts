/**
 * Image decode result interface. Returned by `ImageDecoder.decode()`.
 */
declare class ImageDecodeResult {

  /**
   * A `Boolean`, if `true` indicates that `image` contains the final full-detail output.
   */
  complete: boolean;

  /**
   * A `VideoFrame` containing the decoded image.
   */
  image: VideoFrame;
}
