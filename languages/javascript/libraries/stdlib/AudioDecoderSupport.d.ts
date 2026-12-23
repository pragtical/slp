/**
 * Audio decoder support interface. Members include `config` and `supported`.
 */
declare class AudioDecoderSupport {

  /**
   * A copy of the given config with all the fields recognized by the encoder.
   */
  config: AudioDecoderConfig;

  /**
   * A boolean value which is `true` if the given config is supported by the encoder.
   */
  supported: boolean;
}
