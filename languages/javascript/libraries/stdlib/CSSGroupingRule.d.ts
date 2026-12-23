/**
 * The **`CSSGroupingRule`** interface of the CSS Object Model represents any CSS at-rule that contains other rules nested within it.
 */
declare class CSSGroupingRule extends CSSRule {

  /**
   * The **`cssRules`** property of the CSSGroupingRule interface returns a CSSRuleList containing a collection of CSSRule objects.
   */
  cssRules: CSSRuleList;

  /**
   * The **`deleteRule()`** method of the CSSGroupingRule interface removes a CSS rule from a list of child CSS rules.
   */
  deleteRule(index: number): void;

  /**
   * The **`insertRule()`** method of the CSSGroupingRule interface adds a new CSS rule to a list of CSS rules.
   */
  insertRule(rule: string, index?: number): number;

  /**
   * Prototype shared by instances of `CSSGroupingRule`. Use it to inspect the instance API.
   */
  static prototype: CSSGroupingRule;

  /**
   * Construct an instance with `new CSSGroupingRule()`.
   *
   * The **`CSSGroupingRule`** interface of the CSS Object Model represents any CSS at-rule that contains other rules nested within it.
   */
  constructor();
}
