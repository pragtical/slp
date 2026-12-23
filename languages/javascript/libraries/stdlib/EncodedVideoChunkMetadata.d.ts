/**
 * Encoded video chunk metadata interface. Members include `decoderConfig` and `svc`.
 */
declare class EncodedVideoChunkMetadata {

  /**
   * Decoder config reported in `EncodedVideoChunkMetadata`. Check whether the value is available before using it.
   */
  decoderConfig: VideoDecoderConfig;

  /**
   * Svc reported in `EncodedVideoChunkMetadata`. Check whether the value is available before using it.
   */
  svc: SvcOutputMetadata;
}
