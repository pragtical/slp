/**
 * Video decoder config interface. Pass to `VideoDecoder.configure()`.
 */
declare class VideoDecoderConfig {

  /**
   * A string containing a valid codec string. See "codecs" parameter for details on codec string construction.
   */
  codec: string;

  /**
   * An integer representing the height of the `VideoFrame` in pixels, including any non-visible padding, before any ratio adjustments.
   */
  codedHeight: number;

  /**
   * An integer representing the width of the `VideoFrame` in pixels, including any non-visible padding, before any ratio adjustments.
   */
  codedWidth: number;

  /**
   * Specifies the color space of the pixel data in the `destination`. Can be set to `"srgb"` for the sRGB color space or `"display-p3"` for the display-p3 color space. Only applicable for RGB pixel formats. If unspecified, `"srgb` will be used.
   */
  colorSpace: VideoColorSpaceInit;

  /**
   * An `ArrayBuffer`, a `TypedArray`, or a `DataView` containing a sequence of codec specific bytes, commonly known as extradata.
   */
  description: AllowSharedBufferSource;

  /**
   * An integer representing the vertical dimension of the `VideoFrame` in pixels when displayed.
   */
  displayAspectHeight: number;

  /**
   * An integer representing the horizontal dimension of the `VideoFrame` in pixels when displayed.
   */
  displayAspectWidth: number;

  /**
   * Optional hardware acceleration for `VideoDecoderConfig`. Pass to `VideoDecoder.configure()`.
   */
  hardwareAcceleration: HardwareAcceleration;

  /**
   * A boolean. If `true` this is a hint that the selected decoder should be optimized to minimize the number of `EncodedVideoChunk` objects that have to be decoded before a `VideoFrame` is output.
   */
  optimizeForLatency: boolean;
}
