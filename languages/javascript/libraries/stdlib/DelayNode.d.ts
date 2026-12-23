/**
 * The **`DelayNode`** interface represents a delay-line; an AudioNode audio-processing module that causes a delay between the arrival of an input data and its propagation to the output.
 */
declare class DelayNode extends AudioNode {

  /**
   * The **`delayTime`** property of the DelayNode interface is an a-rate AudioParam representing the amount of delay to apply.
   */
  delayTime: AudioParam;

  /**
   * Prototype shared by instances of `DelayNode`. Use it to inspect the instance API.
   */
  static prototype: DelayNode;

  /**
   * Construct an instance with `new DelayNode(context, options)`.
   *
   * The **`DelayNode`** interface represents a delay-line; an AudioNode audio-processing module that causes a delay between the arrival of an input data and its propagation to the output.
   */
  constructor(context: BaseAudioContext, options?: DelayOptions);
}
