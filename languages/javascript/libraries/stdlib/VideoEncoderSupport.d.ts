/**
 * Video encoder support interface. Members include `config` and `supported`.
 */
declare class VideoEncoderSupport {

  /**
   * A copy of the given config with all the fields recognized by the encoder.
   */
  config: VideoEncoderConfig;

  /**
   * A boolean value which is `true` if the given config is supported by the encoder.
   */
  supported: boolean;
}
