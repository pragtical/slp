/**
 * Options for audio node. Supported fields include `channelCount`, `channelCountMode` and `channelInterpretation`.
 */
declare class AudioNodeOptions {

  /**
   * The `channelCount` property of the interface represents an integer used to determine how many channels are used when up-mixing and down-mixing connections to any inputs to the node.
   */
  channelCount: number;

  /**
   * The `channelCountMode` property of the interface represents an enumerated value describing the way channels must be matched between the node's inputs and outputs.
   */
  channelCountMode: ChannelCountMode;

  /**
   * The `channelInterpretation` property of the `AudioNode` interface represents an enumerated value describing how input channels are mapped to output channels when the number of inputs/outputs is different. For example, this setting defines how a mono input will be up-mixed to a stereo or 5.1 channel output, or how a quad channel input will be down-mixed to a stereo or mono output.
   */
  channelInterpretation: ChannelInterpretation;
}
