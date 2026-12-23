/**
 * Pass an options object to `new SpeechSynthesisEvent()`. Include `utterance`.
 */
declare class SpeechSynthesisEventInit extends EventInit {

  /**
   * The index position of the character in `SpeechSynthesisUtterance.text` that was being spoken when the event was triggered. Its default value is `0`.
   */
  charIndex: number;

  /**
   * The number of characters left to be spoken after the character at the `charIndex` position. Its default value is `0`.
   */
  charLength: number;

  /**
   * The elapsed time in seconds, after the `SpeechSynthesisUtterance.text` started being spoken, at which the event was triggered. Its default value is `0`.
   */
  elapsedTime: number;

  /**
   * The name associated with certain types of events: the name of the SSML marker reached in the case of a `mark` event, or the type of boundary reached in the case of a `boundary` event. It defaults to the empty string (`""`).
   */
  name: string;

  /**
   * A `SpeechSynthesisUtterance` object, which is the speech request the event was triggered on.
   */
  utterance: SpeechSynthesisUtterance;
}
