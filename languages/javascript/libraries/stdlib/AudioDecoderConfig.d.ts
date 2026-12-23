/**
 * Audio decoder config interface. Pass to `AudioDecoder.configure()`.
 */
declare class AudioDecoderConfig {

  /**
   * A string containing a valid codec string. See "codecs" parameter for details on codec string construction.
   */
  codec: string;

  /**
   * An `ArrayBuffer`, a `TypedArray`, or a `DataView` containing a sequence of codec specific bytes, commonly known as extradata.
   */
  description: AllowSharedBufferSource;

  /**
   * An integer representing the number of audio channels.
   */
  numberOfChannels: number;

  /**
   * An integer representing the number of frame samples per second.
   */
  sampleRate: number;
}
