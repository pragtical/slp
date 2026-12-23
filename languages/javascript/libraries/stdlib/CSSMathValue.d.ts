/**
 * The **`CSSMathValue`** interface of the CSS Typed Object Model API a base class for classes representing complex numeric values.
 */
declare class CSSMathValue extends CSSNumericValue {

  /**
   * The **`CSSMathValue.operator`** read-only property of the CSSMathValue interface indicates the operator that the current subtype represents. For example, if the current CSSMathValue subtype is CSSMathSum, this property will return the string "sum".
   */
  operator: CSSMathOperator;

  /**
   * Prototype shared by instances of `CSSMathValue`. Use it to inspect the instance API.
   */
  static prototype: CSSMathValue;

  /**
   * Construct an instance with `new CSSMathValue()`.
   *
   * The **`CSSMathValue`** interface of the CSS Typed Object Model API a base class for classes representing complex numeric values.
   */
  constructor();
}
