/**
 * The **`CSSMathNegate`** interface of the CSS Typed Object Model API negates the value passed into it. It inherits properties and methods from its parent CSSNumericValue.
 */
declare class CSSMathNegate extends CSSMathValue {

  /**
   * The **`CSSMathNegate.value`** read-only property of the CSSMathNegate interface returns a CSSNumericValue object.
   */
  value: CSSNumericValue;

  /**
   * Prototype shared by instances of `CSSMathNegate`. Use it to inspect the instance API.
   */
  static prototype: CSSMathNegate;

  /**
   * Construct an instance with `new CSSMathNegate(arg)`.
   *
   * The **`CSSMathNegate`** interface of the CSS Typed Object Model API negates the value passed into it. It inherits properties and methods from its parent CSSNumericValue.
   */
  constructor(arg: CSSNumberish);
}
