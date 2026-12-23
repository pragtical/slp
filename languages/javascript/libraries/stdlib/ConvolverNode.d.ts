/**
 * The **`ConvolverNode`** interface is an AudioNode that performs a Linear Convolution on a given AudioBuffer, often used to achieve a reverb effect. A ConvolverNode always has exactly one input and one output.
 */
declare class ConvolverNode extends AudioNode {

  /**
   * The **`buffer`** property of the ConvolverNode interface represents a mono, stereo, or 4-channel AudioBuffer containing the (possibly multichannel) impulse response used by the ConvolverNode to create the reverb effect.
   */
  buffer: AudioBuffer | null;

  /**
   * The **`normalize`** property of the ConvolverNode interface is a boolean that controls whether the impulse response from the buffer will be scaled by an equal-power normalization when the buffer attribute is set, or not.
   */
  normalize: boolean;

  /**
   * Prototype shared by instances of `ConvolverNode`. Use it to inspect the instance API.
   */
  static prototype: ConvolverNode;

  /**
   * Construct an instance with `new ConvolverNode(context, options)`.
   *
   * The **`ConvolverNode`** interface is an AudioNode that performs a Linear Convolution on a given AudioBuffer, often used to achieve a reverb effect. A ConvolverNode always has exactly one input and one output.
   */
  constructor(context: BaseAudioContext, options?: ConvolverOptions);
}
