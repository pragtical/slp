/**
 * The **`CSSVariableReferenceValue`** interface of the CSS Typed Object Model API allows you to create a custom name for a built-in CSS value. This object functionality is sometimes called a "CSS variable" and serves the same purpose as the var() function. The custom name must begin with two dashes.
 */
declare class CSSVariableReferenceValue {

  /**
   * The **`fallback`** read-only property of the CSSVariableReferenceValue interface returns the custom property fallback value of the CSSVariableReferenceValue.
   */
  fallback: CSSUnparsedValue | null;

  /**
   * The **`variable`** property of the CSSVariableReferenceValue interface returns the custom property name of the CSSVariableReferenceValue.
   */
  variable: string;

  /**
   * Prototype shared by instances of `CSSVariableReferenceValue`. Use it to inspect the instance API.
   */
  static prototype: CSSVariableReferenceValue;

  /**
   * Construct an instance with `new CSSVariableReferenceValue(variable, fallback)`.
   *
   * The **`CSSVariableReferenceValue`** interface of the CSS Typed Object Model API allows you to create a custom name for a built-in CSS value. This object functionality is sometimes called a "CSS variable" and serves the same purpose as the var() function. The custom name must begin with two dashes.
   */
  constructor(variable: string, fallback?: CSSUnparsedValue | null);
}
