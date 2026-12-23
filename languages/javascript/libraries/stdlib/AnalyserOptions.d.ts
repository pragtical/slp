/**
 * Options for analyser. Supported fields include `fftSize`, `maxDecibels`, `minDecibels` and `smoothingTimeConstant`.
 */
declare class AnalyserOptions extends AudioNodeOptions {

  /**
   * The desired initial size of the FFT for frequency-domain analysis.
   */
  fftSize: number;

  /**
   * The desired initial maximum power in dB for FFT analysis.
   */
  maxDecibels: number;

  /**
   * The desired initial minimum power in dB for FFT analysis.
   */
  minDecibels: number;

  /**
   * The desired initial smoothing constant for the FFT analysis. The default is `0.8`.
   */
  smoothingTimeConstant: number;
}
