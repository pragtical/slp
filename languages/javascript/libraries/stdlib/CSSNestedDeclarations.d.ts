/**
 * The **`CSSNestedDeclarations`** interface of the CSS Rule API is used to group nested CSSRules.
 */
declare class CSSNestedDeclarations extends CSSRule {

  /**
   * The read-only **`style`** property of the CSSNestedDeclarations interface represents the styles associated with the nested rules.
   */
  style: CSSStyleDeclaration;

  /**
   * Prototype shared by instances of `CSSNestedDeclarations`. Use it to inspect the instance API.
   */
  static prototype: CSSNestedDeclarations;

  /**
   * Construct an instance with `new CSSNestedDeclarations()`.
   *
   * The **`CSSNestedDeclarations`** interface of the CSS Rule API is used to group nested CSSRules.
   */
  constructor();
}
