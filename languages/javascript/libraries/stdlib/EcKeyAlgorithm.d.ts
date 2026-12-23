/**
 * Extends `KeyAlgorithm` with ec key algorithm behavior. Members include `namedCurve`.
 */
declare class EcKeyAlgorithm extends KeyAlgorithm {

  /**
   * Required named curve for `EcKeyAlgorithm`. Supply the field as `namedCurve: NamedCurve`.
   */
  namedCurve: NamedCurve;
}
