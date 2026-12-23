/**
 * Options for wave shaper. Supported fields include `curve` and `oversample`.
 */
declare class WaveShaperOptions extends AudioNodeOptions {

  /**
   * The shaping curve used for the waveshaping effect. The input
   */
  curve: number[] | Float32Array;

  /**
   * Specifies what type of oversampling (if any) should be
   */
  oversample: OverSampleType;
}
