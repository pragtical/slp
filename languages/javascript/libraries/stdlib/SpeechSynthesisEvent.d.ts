/**
 * The **`SpeechSynthesisEvent`** interface of the Web Speech API contains information about the current state of SpeechSynthesisUtterance objects that have been processed in the speech service.
 */
declare class SpeechSynthesisEvent extends Event {

  /**
   * The **`charIndex`** read-only property of the SpeechSynthesisUtterance interface returns the index position of the character in SpeechSynthesisUtterance.text that was being spoken when the event was triggered.
   */
  charIndex: number;

  /**
   * The read-only **`charLength`** property of the SpeechSynthesisEvent interface returns the number of characters left to be spoken after the character at the charIndex position.
   */
  charLength: number;

  /**
   * The **`elapsedTime`** read-only property of the SpeechSynthesisEvent returns the elapsed time in seconds, after the SpeechSynthesisUtterance.text started being spoken, at which the event was triggered.
   */
  elapsedTime: number;

  /**
   * The **`name`** read-only property of the SpeechSynthesisUtterance interface returns the name associated with certain types of events occurring as the SpeechSynthesisUtterance.text is being spoken: the name of the SSML marker reached in the case of a mark event, or the type of boundary reached in the case of a boundary event.
   */
  name: string;

  /**
   * The **`utterance`** read-only property of the SpeechSynthesisUtterance interface returns the SpeechSynthesisUtterance instance that the event was triggered on.
   */
  utterance: SpeechSynthesisUtterance;

  /**
   * Prototype shared by instances of `SpeechSynthesisEvent`. Use it to inspect the instance API.
   */
  static prototype: SpeechSynthesisEvent;

  /**
   * Construct an instance with `new SpeechSynthesisEvent(type, eventInitDict)`.
   *
   * The **`SpeechSynthesisEvent`** interface of the Web Speech API contains information about the current state of SpeechSynthesisUtterance objects that have been processed in the speech service.
   */
  constructor(type: string, eventInitDict: SpeechSynthesisEventInit);
}
