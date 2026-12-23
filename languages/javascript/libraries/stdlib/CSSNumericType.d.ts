/**
 * CSS numeric type interface. Returned by `CSSNumericValue.type()`.
 */
declare class CSSNumericType {

  /**
   * Optional angle for `CSSNumericType`. Returned by `CSSNumericValue.type()`.
   */
  angle: number;

  /**
   * Optional flex for `CSSNumericType`. Returned by `CSSNumericValue.type()`.
   */
  flex: number;

  /**
   * Optional frequency for `CSSNumericType`. Returned by `CSSNumericValue.type()`.
   */
  frequency: number;

  /**
   * Integers giving the power of each of these base types in the value, included only if they aren't `0`.
   */
  length: number;

  /**
   * Optional percent for `CSSNumericType`. Returned by `CSSNumericValue.type()`.
   */
  percent: number;

  /**
   * A string naming the base type that percentages in the value will become, such as `"length"`.
   */
  percentHint: CSSNumericBaseType;

  /**
   * Optional resolution for `CSSNumericType`. Returned by `CSSNumericValue.type()`.
   */
  resolution: number;

  /**
   * Optional time for `CSSNumericType`. Returned by `CSSNumericValue.type()`.
   */
  time: number;
}
