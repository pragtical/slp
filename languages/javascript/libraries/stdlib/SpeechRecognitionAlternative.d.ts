/**
 * The **`SpeechRecognitionAlternative`** interface of the Web Speech API represents a single word that has been recognized by the speech recognition service. Available only in secure contexts.
 */
declare class SpeechRecognitionAlternative {

  /**
   * The **`confidence`** read-only property of the SpeechRecognitionResult interface returns a numeric estimate of how confident the speech recognition system is that the recognition is correct.
   */
  confidence: number;

  /**
   * The **`transcript`** read-only property of the SpeechRecognitionResult interface returns a string containing the transcript of the recognized word(s).
   */
  transcript: string;

  /**
   * Prototype shared by instances of `SpeechRecognitionAlternative`. Use it to inspect the instance API.
   */
  static prototype: SpeechRecognitionAlternative;

  /**
   * Construct an instance with `new SpeechRecognitionAlternative()`.
   *
   * The **`SpeechRecognitionAlternative`** interface of the Web Speech API represents a single word that has been recognized by the speech recognition service. Available only in secure contexts.
   */
  constructor();
}
