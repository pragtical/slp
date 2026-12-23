/**
 * The **`CSSMathInvert`** interface of the CSS Typed Object Model API represents a CSS calc() used as calc(1 / <value>). It inherits properties and methods from its parent CSSNumericValue.
 */
declare class CSSMathInvert extends CSSMathValue {

  /**
   * The **`CSSMathInvert.value`** read-only property of the CSSMathInvert interface returns a CSSNumericValue object.
   */
  value: CSSNumericValue;

  /**
   * Prototype shared by instances of `CSSMathInvert`. Use it to inspect the instance API.
   */
  static prototype: CSSMathInvert;

  /**
   * Construct an instance with `new CSSMathInvert(arg)`.
   *
   * The **`CSSMathInvert`** interface of the CSS Typed Object Model API represents a CSS calc() used as calc(1 / <value>). It inherits properties and methods from its parent CSSNumericValue.
   */
  constructor(arg: CSSNumberish);
}
