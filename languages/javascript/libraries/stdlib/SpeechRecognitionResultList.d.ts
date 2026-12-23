/**
 * The **`SpeechRecognitionResultList`** interface of the Web Speech API represents a list of SpeechRecognitionResult objects, or a single one if results are being captured in non-continuous mode. Available only in secure contexts.
 */
declare class SpeechRecognitionResultList {

  /**
   * The **`length`** read-only property of the SpeechRecognitionResultList interface returns the length of the "array" — the number of SpeechRecognitionResult objects in the list.
   */
  length: number;

  /**
   * The **`item`** getter of the SpeechRecognitionResultList interface is a standard getter — it allows SpeechRecognitionResult objects in the list to be accessed via array syntax.
   */
  item(index: number): SpeechRecognitionResult;

  /**
   * Prototype shared by instances of `SpeechRecognitionResultList`. Use it to inspect the instance API.
   */
  static prototype: SpeechRecognitionResultList;

  /**
   * Construct an instance with `new SpeechRecognitionResultList()`.
   *
   * The **`SpeechRecognitionResultList`** interface of the Web Speech API represents a list of SpeechRecognitionResult objects, or a single one if results are being captured in non-continuous mode. Available only in secure contexts.
   */
  constructor();
}
