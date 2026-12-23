/**
 * The **`SpeechSynthesisErrorEvent`** interface of the Web Speech API contains information about any errors that occur while processing SpeechSynthesisUtterance objects in the speech service.
 */
declare class SpeechSynthesisErrorEvent extends SpeechSynthesisEvent {

  /**
   * The **`error`** property of the SpeechSynthesisErrorEvent interface returns an error code indicating what has gone wrong with a speech synthesis attempt.
   */
  error: SpeechSynthesisErrorCode;

  /**
   * Prototype shared by instances of `SpeechSynthesisErrorEvent`. Use it to inspect the instance API.
   */
  static prototype: SpeechSynthesisErrorEvent;

  /**
   * Construct an instance with `new SpeechSynthesisErrorEvent(type, eventInitDict)`.
   *
   * The **`SpeechSynthesisErrorEvent`** interface of the Web Speech API contains information about any errors that occur while processing SpeechSynthesisUtterance objects in the speech service.
   */
  constructor(type: string, eventInitDict: SpeechSynthesisErrorEventInit);
}
