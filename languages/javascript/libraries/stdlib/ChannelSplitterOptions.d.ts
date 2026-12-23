/**
 * Options for channel splitter. Supported fields include `numberOfOutputs`.
 */
declare class ChannelSplitterOptions extends AudioNodeOptions {

  /**
   * A number defining the number of outputs the `ChannelSplitterNode` should have. If not specified, the default value used is 6.
   */
  numberOfOutputs: number;
}
