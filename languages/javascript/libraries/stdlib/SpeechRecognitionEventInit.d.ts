/**
 * Pass an options object to `new SpeechRecognitionEvent()`. Include `results`.
 */
declare class SpeechRecognitionEventInit extends EventInit {

  /**
   * A number representing the lowest index value result in the `SpeechRecognitionResultList` instance that has actually changed.
   */
  resultIndex: number;

  /**
   * A `SpeechRecognitionResultList` object representing all the speech recognition results returned in the associated event.
   */
  results: SpeechRecognitionResultList;
}
