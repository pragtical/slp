/**
 * Audio encoder support interface. Members include `config` and `supported`.
 */
declare class AudioEncoderSupport {

  /**
   * A copy of the given config with all the fields recognized by the encoder.
   */
  config: AudioEncoderConfig;

  /**
   * A boolean value which is `true` if the given config is supported by the encoder.
   */
  supported: boolean;
}
