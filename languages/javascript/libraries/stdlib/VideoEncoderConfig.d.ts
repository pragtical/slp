/**
 * Video encoder config interface. Pass to `VideoEncoder.configure()`.
 */
declare class VideoEncoderConfig {

  /**
   * A string, describing how the user agent should behave when dealing with alpha channels. The default value is "keep".
   */
  alpha: AlphaOption;

  /**
   * Optional avc for `VideoEncoderConfig`. Pass to `VideoEncoder.configure()`.
   */
  avc: AvcEncoderConfig;

  /**
   * An integer containing the average bitrate of the encoded video in units of bits per second.
   */
  bitrate: number;

  /**
   * Optional bitrate mode for `VideoEncoderConfig`. Pass to `VideoEncoder.configure()`.
   */
  bitrateMode: VideoEncoderBitrateMode;

  /**
   * A string containing a valid codec string. See "codecs" parameter for details on codec string construction.
   */
  codec: string;

  /**
   * Optional content hint for `VideoEncoderConfig`. Pass to `VideoEncoder.configure()`.
   */
  contentHint: string;

  /**
   * An integer representing the vertical dimension of each output `EncodedVideoChunk` in pixels when displayed.
   */
  displayHeight: number;

  /**
   * An integer representing the intended display width of each output `EncodedVideoChunk` in pixels when displayed.
   */
  displayWidth: number;

  /**
   * An integer containing the expected frame rate in frames per second.
   */
  framerate: number;

  /**
   * Optional hardware acceleration for `VideoEncoderConfig`. Pass to `VideoEncoder.configure()`.
   */
  hardwareAcceleration: HardwareAcceleration;

  /**
   * An integer representing the height of each output `EncodedVideoChunk` in pixels, before any ratio adjustments.
   */
  height: number;

  /**
   * Optional latency mode for `VideoEncoderConfig`. Pass to `VideoEncoder.configure()`.
   */
  latencyMode: LatencyMode;

  /**
   * A string containing an encoding scalability mode identifier as defined in WebRTC.
   */
  scalabilityMode: string;

  /**
   * An integer representing the width of each output `EncodedVideoChunk` in pixels, before any ratio adjustments.
   */
  width: number;
}
