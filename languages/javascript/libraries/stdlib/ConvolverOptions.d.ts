/**
 * Options for convolver. Supported fields include `buffer` and `disableNormalization`.
 */
declare class ConvolverOptions extends AudioNodeOptions {

  /**
   * Optional buffer for `ConvolverOptions`. Supply the field as `buffer: AudioBuffer | null`.
   */
  buffer: AudioBuffer | null;

  /**
   * A boolean value controlling
   */
  disableNormalization: boolean;
}
