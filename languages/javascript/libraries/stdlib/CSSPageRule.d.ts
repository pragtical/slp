/**
 * **`CSSPageRule`** represents a single CSS
 */
declare class CSSPageRule extends CSSGroupingRule {

  /**
   * The **`selectorText`** property of the CSSPageRule interface gets and sets the selectors associated with the CSSPageRule.
   */
  selectorText: string;

  /**
   * The read-only **`style`** property of the CSSPageRule interface contains a CSSPageDescriptors object representing the descriptors available in the
   */
  style: CSSPageDescriptors;

  /**
   * Prototype shared by instances of `CSSPageRule`. Use it to inspect the instance API.
   */
  static prototype: CSSPageRule;

  /**
   * Construct an instance with `new CSSPageRule()`.
   *
   * **`CSSPageRule`** represents a single CSS
   */
  constructor();
}
