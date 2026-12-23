/**
 * The **`CSSKeywordValue`** interface of the CSS Typed Object Model API creates an object to represent CSS keywords and other identifiers.
 */
declare class CSSKeywordValue extends CSSStyleValue {

  /**
   * The **`value`** property of the CSSKeywordValue interface returns or sets the value of the CSSKeywordValue.
   */
  value: string;

  /**
   * Prototype shared by instances of `CSSKeywordValue`. Use it to inspect the instance API.
   */
  static prototype: CSSKeywordValue;

  /**
   * Construct an instance with `new CSSKeywordValue(value)`.
   *
   * The **`CSSKeywordValue`** interface of the CSS Typed Object Model API creates an object to represent CSS keywords and other identifiers.
   */
  constructor(value: string);
}
