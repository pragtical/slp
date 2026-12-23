/**
 * The **`CSSStyleDeclaration`** interface is the base class for objects that represent CSS declaration blocks with different supported sets of CSS style information:
 */
declare class CSSStyleDeclarationBase {

  /**
   * The **`cssText`** property of the CSSStyleDeclaration interface returns or sets the text of the element's inline style declaration only.
   */
  cssText: string;

  /**
   * The read-only property returns an integer that represents the number of style declarations in this CSS declaration block.
   */
  length: number;

  /**
   * The **`CSSStyleDeclaration.parentRule`** read-only property returns a CSSRule that is the parent of this style block, e.g., a CSSStyleRule representing the style for a CSS selector.
   */
  parentRule: CSSRule | null;

  /**
   * The **`CSSStyleDeclaration.getPropertyPriority()`** method interface returns a string that provides all explicitly set priorities on the CSS property.
   */
  getPropertyPriority(property: string): string;

  /**
   * The **`CSSStyleDeclaration.getPropertyValue()`** method interface returns a string containing the value of a specified CSS property.
   */
  getPropertyValue(property: string): string;

  /**
   * The **`CSSStyleDeclaration.item()`** method interface returns a CSS property name from a CSSStyleDeclaration by index.
   */
  item(index: number): string;

  /**
   * The **`CSSStyleDeclaration.removeProperty()`** method interface removes a property from a CSS style declaration object.
   */
  removeProperty(property: string): string;

  /**
   * The **`CSSStyleDeclaration.setProperty()`** method interface sets a new value for a property on a CSS style declaration object.
   */
  setProperty(property: string, value: string | null, priority?: string): void;
}
