/**
 * Pass an options object to `new AudioProcessingEvent()`. Include `inputBuffer`, `outputBuffer` and `playbackTime`.
 */
declare class AudioProcessingEventInit extends EventInit {

  /**
   * An `AudioBuffer` containing the input audio data.
   */
  inputBuffer: AudioBuffer;

  /**
   * An `AudioBuffer` where the output audio data will be written.
   */
  outputBuffer: AudioBuffer;

  /**
   * A number representing the time when the audio will be played.
   */
  playbackTime: number;
}
