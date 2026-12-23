/**
 * The **`SpeechRecognitionErrorEvent`** interface of the Web Speech API represents error messages from the recognition service. Available only in secure contexts.
 */
declare class SpeechRecognitionErrorEvent extends Event {

  /**
   * The **`error`** read-only property of the SpeechRecognitionErrorEvent interface returns the type of error raised.
   */
  error: SpeechRecognitionErrorCode;

  /**
   * The **`message`** read-only property of the SpeechRecognitionErrorEvent interface returns a message describing the error in more detail.
   */
  message: string;

  /**
   * Prototype shared by instances of `SpeechRecognitionErrorEvent`. Use it to inspect the instance API.
   */
  static prototype: SpeechRecognitionErrorEvent;

  /**
   * Construct an instance with `new SpeechRecognitionErrorEvent(type, eventInitDict)`.
   *
   * The **`SpeechRecognitionErrorEvent`** interface of the Web Speech API represents error messages from the recognition service. Available only in secure contexts.
   */
  constructor(type: string, eventInitDict: SpeechRecognitionErrorEventInit);
}
