/**
 * Audio encoder config interface. Pass to `AudioEncoder.configure()`.
 */
declare class AudioEncoderConfig {

  /**
   * Optional aac for `AudioEncoderConfig`. Pass to `AudioEncoder.configure()`.
   */
  aac: AacEncoderConfig;

  /**
   * An integer representing the bitrate.
   */
  bitrate: number;

  /**
   * Optional bitrate mode for `AudioEncoderConfig`. Pass to `AudioEncoder.configure()`.
   */
  bitrateMode: BitrateMode;

  /**
   * A string containing a valid codec string. See "codecs" parameter for details on codec string construction.
   */
  codec: string;

  /**
   * An integer representing the number of audio channels.
   */
  numberOfChannels: number;

  /**
   * Output `EncodedAudioChunk`s in Opus format. In this case, no metadata are necessary to decode the encoded audio stream.
   */
  opus: OpusEncoderConfig;

  /**
   * An integer representing the number of frame samples per second.
   */
  sampleRate: number;
}
