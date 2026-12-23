/**
 * The **`SpeechSynthesisVoice`** interface of the Web Speech API represents a voice that the system supports. Every SpeechSynthesisVoice has its own relative speech service including information about language, name and URI.
 */
declare class SpeechSynthesisVoice {

  /**
   * The **`default`** read-only property of the SpeechSynthesisVoice interface returns a boolean value indicating whether the voice is the default voice for the current app (true), or not (false.)
   */
  default: boolean;

  /**
   * The **`lang`** read-only property of the SpeechSynthesisVoice interface returns a BCP 47 language tag indicating the language of the voice.
   */
  lang: string;

  /**
   * The **`localService`** read-only property of the SpeechSynthesisVoice interface returns a boolean value indicating whether the voice is supplied by a local speech synthesizer service (true), or a remote speech synthesizer service (false.)
   */
  localService: boolean;

  /**
   * The **`name`** read-only property of the SpeechSynthesisVoice interface returns a human-readable name that represents the voice.
   */
  name: string;

  /**
   * The **`voiceURI`** read-only property of the SpeechSynthesisVoice interface returns the type of URI and location of the speech synthesis service for this voice.
   */
  voiceURI: string;

  /**
   * Prototype shared by instances of `SpeechSynthesisVoice`. Use it to inspect the instance API.
   */
  static prototype: SpeechSynthesisVoice;

  /**
   * Construct an instance with `new SpeechSynthesisVoice()`.
   *
   * The **`SpeechSynthesisVoice`** interface of the Web Speech API represents a voice that the system supports. Every SpeechSynthesisVoice has its own relative speech service including information about language, name and URI.
   */
  constructor();
}
