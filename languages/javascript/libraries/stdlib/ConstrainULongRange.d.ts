/**
 * Extends `ULongRange` with constrain u long range behavior. Members include `exact` and `ideal`.
 */
declare class ConstrainULongRange extends ULongRange {

  /**
   * Optional exact for `ConstrainULongRange`. Supply the field as `exact: number`.
   */
  exact: number;

  /**
   * Optional ideal for `ConstrainULongRange`. Supply the field as `ideal: number`.
   */
  ideal: number;
}
