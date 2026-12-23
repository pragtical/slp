/**
 * The **`AudioDestinationNode`** interface represents the end destination of an audio graph in a given context — usually the speakers of your device. It can also be the node that will "record" the audio data when used with an OfflineAudioContext.
 */
declare class AudioDestinationNode extends AudioNode {

  /**
   * The **`maxChannelCount`** property of the AudioDestinationNode interface is an unsigned long defining the maximum amount of channels that the physical device can handle.
   */
  maxChannelCount: number;

  /**
   * Prototype shared by instances of `AudioDestinationNode`. Use it to inspect the instance API.
   */
  static prototype: AudioDestinationNode;

  /**
   * Construct an instance with `new AudioDestinationNode()`.
   *
   * The **`AudioDestinationNode`** interface represents the end destination of an audio graph in a given context — usually the speakers of your device. It can also be the node that will "record" the audio data when used with an OfflineAudioContext.
   */
  constructor();
}
