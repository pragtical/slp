/**
 * Options for oscillator. Supported fields include `detune`, `frequency`, `periodicWave` and `type`.
 */
declare class OscillatorOptions extends AudioNodeOptions {

  /**
   * A detuning value (in cents) which will offset
   */
  detune: number;

  /**
   * The frequency (in hertz) of the periodic
   */
  frequency: number;

  /**
   * An arbitrary period waveform described by a `PeriodicWave`
   */
  periodicWave: PeriodicWave;

  /**
   * Optional type for `OscillatorOptions`. Supply the field as `type: OscillatorType`.
   */
  type: OscillatorType;
}
