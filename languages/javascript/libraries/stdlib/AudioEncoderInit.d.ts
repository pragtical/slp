/**
 * Pass an options object to `new AudioEncoder()`. Include `error` and `output`.
 */
declare class AudioEncoderInit {

  /**
   * A callback which takes an `Error` object as its only argument.
   */
  error: WebCodecsErrorCallback;

  /**
   * An index describing which output from the current `AudioNode` is to be disconnected. The index numbers are defined according to the number of output channels (see Audio channels).
   */
  output: EncodedAudioChunkOutputCallback;
}
