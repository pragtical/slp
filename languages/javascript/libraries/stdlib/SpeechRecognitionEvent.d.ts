/**
 * The **`SpeechRecognitionEvent`** interface of the Web Speech API represents the event object for the result and nomatch events, and contains all the data associated with an interim or final speech recognition result. Available only in secure contexts.
 */
declare class SpeechRecognitionEvent extends Event {

  /**
   * The **`resultIndex`** read-only property of the SpeechRecognitionEvent interface returns the lowest index value result in the SpeechRecognitionResultList "array" that has actually changed.
   */
  resultIndex: number;

  /**
   * The **`results`** read-only property of the SpeechRecognitionEvent interface returns a SpeechRecognitionResultList object representing all the speech recognition results for the current session.
   */
  results: SpeechRecognitionResultList;

  /**
   * Prototype shared by instances of `SpeechRecognitionEvent`. Use it to inspect the instance API.
   */
  static prototype: SpeechRecognitionEvent;

  /**
   * Construct an instance with `new SpeechRecognitionEvent(type, eventInitDict)`.
   *
   * The **`SpeechRecognitionEvent`** interface of the Web Speech API represents the event object for the result and nomatch events, and contains all the data associated with an interim or final speech recognition result. Available only in secure contexts.
   */
  constructor(type: string, eventInitDict: SpeechRecognitionEventInit);
}
