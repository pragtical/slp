/**
 * The **`PeriodicWave`** interface defines a periodic waveform that can be used to shape the output of an OscillatorNode.
 */
declare class PeriodicWave {

  /**
   * Prototype shared by instances of `PeriodicWave`. Use it to inspect the instance API.
   */
  static prototype: PeriodicWave;

  /**
   * Construct an instance with `new PeriodicWave(context, options)`.
   *
   * The **`PeriodicWave`** interface defines a periodic waveform that can be used to shape the output of an OscillatorNode.
   */
  constructor(context: BaseAudioContext, options?: PeriodicWaveOptions);
}
