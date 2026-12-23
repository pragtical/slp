/**
 * The **`ChannelSplitterNode`** interface, often used in conjunction with its opposite, ChannelMergerNode, separates the different channels of an audio source into a set of mono outputs. This is useful for accessing each channel separately, e.g., for performing channel mixing where gain must be separately controlled on each channel.
 */
declare class ChannelSplitterNode extends AudioNode {

  /**
   * Prototype shared by instances of `ChannelSplitterNode`. Use it to inspect the instance API.
   */
  static prototype: ChannelSplitterNode;

  /**
   * Construct an instance with `new ChannelSplitterNode(context, options)`.
   *
   * The **`ChannelSplitterNode`** interface, often used in conjunction with its opposite, ChannelMergerNode, separates the different channels of an audio source into a set of mono outputs. This is useful for accessing each channel separately, e.g., for performing channel mixing where gain must be separately controlled on each channel.
   */
  constructor(context: BaseAudioContext, options?: ChannelSplitterOptions);
}
