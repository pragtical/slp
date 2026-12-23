/**
 * The **`VideoColorSpace`** interface of the WebCodecs API represents the color space of a video.
 */
declare class VideoColorSpace {

  /**
   * The **`fullRange`** read-only property of the VideoColorSpace interface returns true if full-range color values are used.
   */
  fullRange: boolean | null;

  /**
   * The **`matrix`** read-only property of the VideoColorSpace interface returns the matrix coefficient of the video. Matrix coefficients describe the relationship between sample component values and color coordinates.
   */
  matrix: VideoMatrixCoefficients | null;

  /**
   * The **`primaries`** read-only property of the VideoColorSpace interface returns the color gamut of the video.
   */
  primaries: VideoColorPrimaries | null;

  /**
   * The **`transfer`** read-only property of the VideoColorSpace interface returns the opto-electronic transfer characteristics of the video.
   */
  transfer: VideoTransferCharacteristics | null;

  /**
   * The **`toJSON()`** method of the VideoColorSpace interface is a serializer that returns a JSON representation of the VideoColorSpace object.
   */
  toJSON(): VideoColorSpaceInit;

  /**
   * Prototype shared by instances of `VideoColorSpace`. Use it to inspect the instance API.
   */
  static prototype: VideoColorSpace;

  /**
   * Construct an instance with `new VideoColorSpace(init)`.
   *
   * The **`VideoColorSpace`** interface of the WebCodecs API represents the color space of a video.
   */
  constructor(init?: VideoColorSpaceInit);
}
