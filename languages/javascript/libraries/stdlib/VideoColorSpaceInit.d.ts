/**
 * Pass an options object to `new VideoColorSpace()`. Returned by `VideoColorSpace.toJSON()`. Supported fields include `fullRange`, `matrix`, `primaries` and `transfer`.
 */
declare class VideoColorSpaceInit {

  /**
   * A `Boolean`, `true` if full-range color values are used in the video.
   */
  fullRange: boolean | null;

  /**
   * Set the initial `matrix` value for `VideoColorSpace`. The `matrix` read-only property of the `VideoColorSpace` interface returns the matrix coefficient of the video. Matrix coefficients describe the relationship between sample component values and color coordinates.
   */
  matrix: VideoMatrixCoefficients | null;

  /**
   * Set the initial `primaries` value for `VideoColorSpace`. The `primaries` read-only property of the `VideoColorSpace` interface returns the color `gamut` of the video.
   */
  primaries: VideoColorPrimaries | null;

  /**
   * Set the initial `transfer` value for `VideoColorSpace`. The `transfer` read-only property of the `VideoColorSpace` interface returns the opto-electronic transfer characteristics of the video.
   */
  transfer: VideoTransferCharacteristics | null;
}
