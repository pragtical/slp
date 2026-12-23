/**
 * An object implementing the **`CSSConditionRule`** interface represents a single condition CSS at-rule, which consists of a condition and a statement block.
 */
declare class CSSConditionRule extends CSSGroupingRule {

  /**
   * The read-only **`conditionText`** property of the CSSConditionRule interface returns or sets the text of the CSS rule.
   */
  conditionText: string;

  /**
   * Prototype shared by instances of `CSSConditionRule`. Use it to inspect the instance API.
   */
  static prototype: CSSConditionRule;

  /**
   * Construct an instance with `new CSSConditionRule()`.
   *
   * An object implementing the **`CSSConditionRule`** interface represents a single condition CSS at-rule, which consists of a condition and a statement block.
   */
  constructor();
}
