/**
 * Options for biquad filter. Supported fields include `Q`, `detune`, `frequency` and `gain`.
 */
declare class BiquadFilterOptions extends AudioNodeOptions {

  /**
   * Named value for q on `BiquadFilterOptions`. Compare against `BiquadFilterOptions.Q` to avoid depending on the numeric code.
   */
  Q: number;

  /**
   * Offset the filter frequency in cents. The default of zero leaves the frequency unchanged.
   */
  detune: number;

  /**
   * Filter frequency in hertz. Defaults to 350 Hz. The filter type determines how the frequency affects the signal.
   */
  frequency: number;

  /**
   * Optional gain for `BiquadFilterOptions`. Supply the field as `gain: number`.
   */
  gain: number;

  /**
   * Optional type for `BiquadFilterOptions`. Supply the field as `type: BiquadFilterType`.
   */
  type: BiquadFilterType;
}
