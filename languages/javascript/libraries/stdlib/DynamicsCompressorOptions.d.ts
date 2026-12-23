/**
 * Options for dynamics compressor. Supported fields include `attack`, `knee`, `ratio` and `release`.
 */
declare class DynamicsCompressorOptions extends AudioNodeOptions {

  /**
   * The amount of time (in seconds) to reduce the gain by 10dB.
   */
  attack: number;

  /**
   * Optional knee for `DynamicsCompressorOptions`. Supply the field as `knee: number`.
   */
  knee: number;

  /**
   * The amount of dB change in input for a 1 dB change in output.
   */
  ratio: number;

  /**
   * The amount of time (in seconds) to increase the gain by 10dB. Its
   */
  release: number;

  /**
   * The decibel value above which the compression will start taking effect.
   */
  threshold: number;
}
