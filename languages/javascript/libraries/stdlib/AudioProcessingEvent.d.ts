/**
 * The **`AudioProcessingEvent`** interface of the Web Audio API represents events that occur when a ScriptProcessorNode input buffer is ready to be processed.
 */
declare class AudioProcessingEvent extends Event {

  /**
   * The **`inputBuffer`** read-only property of the AudioProcessingEvent interface represents the input buffer of an audio processing event.
   */
  inputBuffer: AudioBuffer;

  /**
   * The **`outputBuffer`** read-only property of the AudioProcessingEvent interface represents the output buffer of an audio processing event.
   */
  outputBuffer: AudioBuffer;

  /**
   * The **`playbackTime`** read-only property of the AudioProcessingEvent interface represents the time when the audio will be played. It is in the same coordinate system as the time used by the AudioContext.
   */
  playbackTime: number;

  /**
   * Prototype shared by instances of `AudioProcessingEvent`. Use it to inspect the instance API.
   */
  static prototype: AudioProcessingEvent;

  /**
   * Construct an instance with `new AudioProcessingEvent(type, eventInitDict)`.
   *
   * The **`AudioProcessingEvent`** interface of the Web Audio API represents events that occur when a ScriptProcessorNode input buffer is ready to be processed.
   */
  constructor(type: string, eventInitDict: AudioProcessingEventInit);
}
