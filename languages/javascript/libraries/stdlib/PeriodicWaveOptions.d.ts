/**
 * Options for periodic wave. Supported fields include `imag` and `real`.
 */
declare class PeriodicWaveOptions extends PeriodicWaveConstraints {

  /**
   * A `Float32Array` containing the sine terms that
   */
  imag: number[] | Float32Array;

  /**
   * A `Float32Array` containing the cosine terms
   */
  real: number[] | Float32Array;
}
