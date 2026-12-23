/**
 * Options for video. Include `bitrate`, `contentType`, `framerate` and `height`.
 */
declare class VideoConfiguration {

  /**
   * An integer containing the average bitrate of the encoded video in units of bits per second.
   */
  bitrate: number;

  /**
   * Optional color gamut for `VideoConfiguration`. Supply the field as `colorGamut: ColorGamut`.
   */
  colorGamut: ColorGamut;

  /**
   * Required content type for `VideoConfiguration`. Supply the field as `contentType: string`.
   */
  contentType: string;

  /**
   * An integer containing the expected frame rate in frames per second.
   */
  framerate: number;

  /**
   * Optional has alpha channel for `VideoConfiguration`. Supply the field as `hasAlphaChannel: boolean`.
   */
  hasAlphaChannel: boolean;

  /**
   * Optional hdr metadata type for `VideoConfiguration`. Supply the field as `hdrMetadataType: HdrMetadataType`.
   */
  hdrMetadataType: HdrMetadataType;

  /**
   * The height of the frame.
   */
  height: number;

  /**
   * A string containing an encoding scalability mode identifier as defined in WebRTC.
   */
  scalabilityMode: string;

  /**
   * Optional transfer function for `VideoConfiguration`. Supply the field as `transferFunction: TransferFunction`.
   */
  transferFunction: TransferFunction;

  /**
   * The width of the frame.
   */
  width: number;
}
