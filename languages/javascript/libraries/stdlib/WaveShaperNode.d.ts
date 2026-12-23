/**
 * The **`WaveShaperNode`** interface represents a non-linear distorter.
 */
declare class WaveShaperNode extends AudioNode {

  /**
   * The **`curve`** property of the WaveShaperNode interface is a Float32Array of numbers describing the distortion to apply.
   */
  curve: Float32Array<ArrayBuffer> | null;

  /**
   * The **`oversample`** property of the WaveShaperNode interface is an enumerated value indicating if oversampling must be used. Oversampling is a technique for creating more samples (up-sampling) before applying a distortion effect to the audio signal.
   */
  oversample: OverSampleType;

  /**
   * Prototype shared by instances of `WaveShaperNode`. Use it to inspect the instance API.
   */
  static prototype: WaveShaperNode;

  /**
   * Construct an instance with `new WaveShaperNode(context, options)`.
   *
   * The **`WaveShaperNode`** interface represents a non-linear distorter.
   */
  constructor(context: BaseAudioContext, options?: WaveShaperOptions);
}
