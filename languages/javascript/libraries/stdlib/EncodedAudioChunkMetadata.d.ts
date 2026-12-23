/**
 * Encoded audio chunk metadata interface. Members include `decoderConfig`.
 */
declare class EncodedAudioChunkMetadata {

  /**
   * Decoder config reported in `EncodedAudioChunkMetadata`. Check whether the value is available before using it.
   */
  decoderConfig: AudioDecoderConfig;
}
