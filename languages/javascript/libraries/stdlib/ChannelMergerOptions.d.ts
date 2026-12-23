/**
 * Options for channel merger. Supported fields include `numberOfInputs`.
 */
declare class ChannelMergerOptions extends AudioNodeOptions {

  /**
   * A number defining the number of inputs the `ChannelMergerNode` should have. If not specified, the default value used is 6.
   */
  numberOfInputs: number;
}
