/**
 * The **`CSSMathSum`** interface of the CSS Typed Object Model API represents the result obtained by calling add(), sub(), or toSum() on CSSNumericValue.
 */
declare class CSSMathSum extends CSSMathValue {

  /**
   * The **`CSSMathSum.values`** read-only property of the CSSMathSum interface returns a CSSNumericArray object which contains one or more CSSNumericValue objects.
   */
  values: CSSNumericArray;

  /**
   * Prototype shared by instances of `CSSMathSum`. Use it to inspect the instance API.
   */
  static prototype: CSSMathSum;

  /**
   * Construct an instance with `new CSSMathSum(args)`.
   *
   * The **`CSSMathSum`** interface of the CSS Typed Object Model API represents the result obtained by calling add(), sub(), or toSum() on CSSNumericValue.
   */
  constructor(...args: CSSNumberish[]);
}
