/**
 * The **`ChannelMergerNode`** interface, often used in conjunction with its opposite, ChannelSplitterNode, reunites different mono inputs into a single output. Each input is used to fill a channel of the output. This is useful for accessing each channel separately, e.g., for performing channel mixing where gain must be separately controlled on each channel.
 */
declare class ChannelMergerNode extends AudioNode {

  /**
   * Prototype shared by instances of `ChannelMergerNode`. Use it to inspect the instance API.
   */
  static prototype: ChannelMergerNode;

  /**
   * Construct an instance with `new ChannelMergerNode(context, options)`.
   *
   * The **`ChannelMergerNode`** interface, often used in conjunction with its opposite, ChannelSplitterNode, reunites different mono inputs into a single output. Each input is used to fill a channel of the output. This is useful for accessing each channel separately, e.g., for performing channel mixing where gain must be separately controlled on each channel.
   */
  constructor(context: BaseAudioContext, options?: ChannelMergerOptions);
}
