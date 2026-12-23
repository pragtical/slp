/**
 * Video encoder encode options for avc interface. Members include `quantizer`.
 */
declare class VideoEncoderEncodeOptionsForAvc {

  /**
   * Frame quantizer value 0 to 51. Only effective if `VideoEncoder` was configured with `quantizer` bitrate mode.
   */
  quantizer: number | null;
}
