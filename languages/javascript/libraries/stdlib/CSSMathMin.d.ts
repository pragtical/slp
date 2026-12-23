/**
 * The **`CSSMathMin`** interface of the CSS Typed Object Model API represents the CSS min() function. It inherits properties and methods from its parent CSSNumericValue.
 */
declare class CSSMathMin extends CSSMathValue {

  /**
   * The **`CSSMathMin.values`** read-only property of the CSSMathMin interface returns a CSSNumericArray object which contains one or more CSSNumericValue objects.
   */
  values: CSSNumericArray;

  /**
   * Prototype shared by instances of `CSSMathMin`. Use it to inspect the instance API.
   */
  static prototype: CSSMathMin;

  /**
   * Construct an instance with `new CSSMathMin(args)`.
   *
   * The **`CSSMathMin`** interface of the CSS Typed Object Model API represents the CSS min() function. It inherits properties and methods from its parent CSSNumericValue.
   */
  constructor(...args: CSSNumberish[]);
}
