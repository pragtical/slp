/**
 * Pass an options object to `new AudioDecoder()`. Include `error` and `output`.
 */
declare class AudioDecoderInit {

  /**
   * A callback which is passed a single argument of the error that has been thrown.
   */
  error: WebCodecsErrorCallback;

  /**
   * A callback which is passed a single argument of an `AudioData` object.
   */
  output: AudioDataOutputCallback;
}
