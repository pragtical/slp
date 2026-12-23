/**
 * The **`CSSMathProduct`** interface of the CSS Typed Object Model API represents the result obtained by calling add(), sub(), or toSum() on CSSNumericValue. It inherits properties and methods from its parent CSSNumericValue.
 */
declare class CSSMathProduct extends CSSMathValue {

  /**
   * The **`CSSMathProduct.values`** read-only property of the CSSMathProduct interface returns a CSSNumericArray object which contains one or more CSSNumericValue objects.
   */
  values: CSSNumericArray;

  /**
   * Prototype shared by instances of `CSSMathProduct`. Use it to inspect the instance API.
   */
  static prototype: CSSMathProduct;

  /**
   * Construct an instance with `new CSSMathProduct(args)`.
   *
   * The **`CSSMathProduct`** interface of the CSS Typed Object Model API represents the result obtained by calling add(), sub(), or toSum() on CSSNumericValue. It inherits properties and methods from its parent CSSNumericValue.
   */
  constructor(...args: CSSNumberish[]);
}
