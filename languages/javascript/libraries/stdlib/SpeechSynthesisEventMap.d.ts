/**
 * Speech synthesis event map interface. Pass to `SpeechSynthesis.addEventListener()` and `SpeechSynthesis.removeEventListener()`.
 */
declare class SpeechSynthesisEventMap {

  /**
   * The `voiceschanged` event supplies a `Event` to a listener registered for this name.
   */
  voiceschanged: Event;
}
