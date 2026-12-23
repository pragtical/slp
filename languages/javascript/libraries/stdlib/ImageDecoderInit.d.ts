/**
 * Pass an options object to `new ImageDecoder()`. Include `data` and `type`.
 */
declare class ImageDecoderInit {

  /**
   * Specifies whether the image should be decoded using color space conversion.
   */
  colorSpaceConversion: ColorSpaceConversion;

  /**
   * An `ArrayBuffer`, a `TypedArray`, a `DataView`, or a `ReadableStream` of bytes representing an encoded image type as described by `type`.
   */
  data: ImageBufferSource;

  /**
   * An integer indicating the desired height for the decoded output. Has no effect unless the image codec supports variable resolution decoding.
   */
  desiredHeight: number;

  /**
   * An integer indicating the desired width for the decoded output. Has no effect unless the image codec supports variable resolution decoding.
   */
  desiredWidth: number;

  /**
   * A `Boolean` indicating whether the initial track selection should prefer an animated track.
   */
  preferAnimation: boolean;

  /**
   * An array of `ArrayBuffer`s that `ImageDecoder` will detach and take ownership of. If the array contains the `ArrayBuffer` backing `data`, `ImageDecoder` will use that buffer directly instead of copying from it.
   */
  transfer: ArrayBuffer[];

  /**
   * A string containing the MIME type of the image file to be decoded.
   */
  type: string;
}
