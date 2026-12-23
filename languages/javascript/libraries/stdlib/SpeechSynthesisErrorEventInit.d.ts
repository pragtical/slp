/**
 * Pass an options object to `new SpeechSynthesisErrorEvent()`. Include `error`.
 */
declare class SpeechSynthesisErrorEventInit extends SpeechSynthesisEventInit {

  /**
   * The `error` property of the `SpeechSynthesisErrorEvent` interface returns an error code indicating what has gone wrong with a speech synthesis attempt.
   */
  error: SpeechSynthesisErrorCode;
}
