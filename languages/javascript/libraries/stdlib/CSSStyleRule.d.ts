/**
 * The **`CSSStyleRule`** interface represents a single CSS style rule.
 */
declare class CSSStyleRule extends CSSGroupingRule {

  /**
   * The **`selectorText`** property of the CSSStyleRule interface gets and sets the selectors associated with the CSSStyleRule.
   */
  selectorText: string;

  /**
   * The read-only **`style`** property of the CSSStyleRule interface contains a CSSStyleProperties object representing the properties list in this style rule's body.
   */
  style: CSSStyleDeclaration;

  /**
   * The **`styleMap`** read-only property of the CSSStyleRule interface returns a StylePropertyMap object which provides access to the rule's property-value pairs.
   */
  styleMap: StylePropertyMap;

  /**
   * Prototype shared by instances of `CSSStyleRule`. Use it to inspect the instance API.
   */
  static prototype: CSSStyleRule;

  /**
   * Construct an instance with `new CSSStyleRule()`.
   *
   * The **`CSSStyleRule`** interface represents a single CSS style rule.
   */
  constructor();
}
