/**
 * Pass an options object to `new OfflineAudioCompletionEvent()`. Include `renderedBuffer`.
 */
declare class OfflineAudioCompletionEventInit extends EventInit {

  /**
   * The rendered `AudioBuffer` containing the audio data.
   */
  renderedBuffer: AudioBuffer;
}
