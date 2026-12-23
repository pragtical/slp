/**
 * The **`StereoPannerNode`** interface of the Web Audio API represents a simple stereo panner node that can be used to pan an audio stream left or right. It is an AudioNode audio-processing module that positions an incoming audio stream in a stereo image using a low-cost equal-power panning algorithm.
 */
declare class StereoPannerNode extends AudioNode {

  /**
   * The **`pan`** property of the StereoPannerNode interface is an a-rate AudioParam representing the amount of panning to apply. The value can range between -1 (full left pan) and 1 (full right pan).
   */
  pan: AudioParam;

  /**
   * Prototype shared by instances of `StereoPannerNode`. Use it to inspect the instance API.
   */
  static prototype: StereoPannerNode;

  /**
   * Construct an instance with `new StereoPannerNode(context, options)`.
   *
   * The **`StereoPannerNode`** interface of the Web Audio API represents a simple stereo panner node that can be used to pan an audio stream left or right. It is an AudioNode audio-processing module that positions an incoming audio stream in a stereo image using a low-cost equal-power panning algorithm.
   */
  constructor(context: BaseAudioContext, options?: StereoPannerOptions);
}
