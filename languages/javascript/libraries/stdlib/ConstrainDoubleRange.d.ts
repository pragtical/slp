/**
 * Extends `DoubleRange` with constrain double range behavior. Members include `exact` and `ideal`.
 */
declare class ConstrainDoubleRange extends DoubleRange {

  /**
   * Optional exact for `ConstrainDoubleRange`. Supply the field as `exact: number`.
   */
  exact: number;

  /**
   * Optional ideal for `ConstrainDoubleRange`. Supply the field as `ideal: number`.
   */
  ideal: number;
}
