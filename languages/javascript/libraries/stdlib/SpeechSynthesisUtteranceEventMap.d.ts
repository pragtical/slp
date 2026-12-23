/**
 * Speech synthesis utterance event map interface. Pass to `SpeechSynthesisUtterance.addEventListener()` and `SpeechSynthesisUtterance.removeEventListener()`.
 */
declare class SpeechSynthesisUtteranceEventMap {

  /**
   * The `boundary` event supplies a `SpeechSynthesisEvent` to a listener registered for this name.
   */
  boundary: SpeechSynthesisEvent;

  /**
   * The `end` event supplies a `SpeechSynthesisEvent` to a listener registered for this name.
   */
  end: SpeechSynthesisEvent;

  /**
   * The `error` event supplies a `SpeechSynthesisErrorEvent` to a listener registered for this name.
   */
  error: SpeechSynthesisErrorEvent;

  /**
   * The `mark` event supplies a `SpeechSynthesisEvent` to a listener registered for this name.
   */
  mark: SpeechSynthesisEvent;

  /**
   * The `pause` event supplies a `SpeechSynthesisEvent` to a listener registered for this name.
   */
  pause: SpeechSynthesisEvent;

  /**
   * The `resume` event supplies a `SpeechSynthesisEvent` to a listener registered for this name.
   */
  resume: SpeechSynthesisEvent;

  /**
   * The `start` event supplies a `SpeechSynthesisEvent` to a listener registered for this name.
   */
  start: SpeechSynthesisEvent;
}
