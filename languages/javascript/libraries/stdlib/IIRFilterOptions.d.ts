/**
 * Options for iir filter. Include `feedback` and `feedforward`.
 */
declare class IIRFilterOptions extends AudioNodeOptions {

  /**
   * A sequence of feedback coefficients.
   */
  feedback: number[];

  /**
   * A sequence of feedforward coefficients.
   */
  feedforward: number[];
}
