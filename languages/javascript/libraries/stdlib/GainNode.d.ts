/**
 * The **`GainNode`** interface represents a change in volume. It is an AudioNode audio-processing module that causes a given gain to be applied to the input data before its propagation to the output. A GainNode always has exactly one input and one output, both with the same number of channels.
 */
declare class GainNode extends AudioNode {

  /**
   * The **`gain`** property of the GainNode interface is an a-rate AudioParam representing the amount of gain to apply.
   */
  gain: AudioParam;

  /**
   * Prototype shared by instances of `GainNode`. Use it to inspect the instance API.
   */
  static prototype: GainNode;

  /**
   * Construct an instance with `new GainNode(context, options)`.
   *
   * The **`GainNode`** interface represents a change in volume. It is an AudioNode audio-processing module that causes a given gain to be applied to the input data before its propagation to the output. A GainNode always has exactly one input and one output, both with the same number of channels.
   */
  constructor(context: BaseAudioContext, options?: GainOptions);
}
