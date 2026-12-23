/**
 * Options for video encoder encode. Pass to `VideoEncoder.encode()`. Supported fields include `avc` and `keyFrame`.
 */
declare class VideoEncoderEncodeOptions {

  /**
   * Encode options for the AVC (H.264) codec.
   */
  avc: VideoEncoderEncodeOptionsForAvc;

  /**
   * A `Boolean`, defaulting to `false` giving the user agent flexibility to decide if this frame should be encoded as a key frame. If `true` this indicates that the given frame must be encoded as a key frame.
   */
  keyFrame: boolean;
}
