/**
 * The Web Audio API **`OfflineAudioCompletionEvent`** interface represents events that occur when the processing of an OfflineAudioContext is terminated. The complete event uses this interface.
 */
declare class OfflineAudioCompletionEvent extends Event {

  /**
   * The **`renderedBuffer`** read-only property of the OfflineAudioCompletionEvent interface is an AudioBuffer containing the result of processing an OfflineAudioContext.
   */
  renderedBuffer: AudioBuffer;

  /**
   * Prototype shared by instances of `OfflineAudioCompletionEvent`. Use it to inspect the instance API.
   */
  static prototype: OfflineAudioCompletionEvent;

  /**
   * Construct an instance with `new OfflineAudioCompletionEvent(type, eventInitDict)`.
   *
   * The Web Audio API **`OfflineAudioCompletionEvent`** interface represents events that occur when the processing of an OfflineAudioContext is terminated. The complete event uses this interface.
   */
  constructor(type: string, eventInitDict: OfflineAudioCompletionEventInit);
}
