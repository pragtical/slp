/**
 * The **`CSSMathMax`** interface of the CSS Typed Object Model API represents the CSS max() function. It inherits properties and methods from its parent CSSNumericValue.
 */
declare class CSSMathMax extends CSSMathValue {

  /**
   * The **`CSSMathMax.values`** read-only property of the CSSMathMax interface returns a CSSNumericArray object which contains one or more CSSNumericValue objects.
   */
  values: CSSNumericArray;

  /**
   * Prototype shared by instances of `CSSMathMax`. Use it to inspect the instance API.
   */
  static prototype: CSSMathMax;

  /**
   * Construct an instance with `new CSSMathMax(args)`.
   *
   * The **`CSSMathMax`** interface of the CSS Typed Object Model API represents the CSS max() function. It inherits properties and methods from its parent CSSNumericValue.
   */
  constructor(...args: CSSNumberish[]);
}
