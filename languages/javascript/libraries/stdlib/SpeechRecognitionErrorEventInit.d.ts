/**
 * Pass an options object to `new SpeechRecognitionErrorEvent()`. Include `error`.
 */
declare class SpeechRecognitionErrorEventInit extends EventInit {

  /**
   * An enumerated value representing the type of error. See the possible `error` values.
   */
  error: SpeechRecognitionErrorCode;

  /**
   * A string containing more details about the error that was raised. Note that the specification does not define the exact wording of these messages — implementers must define their own wording.
   */
  message: string;
}
