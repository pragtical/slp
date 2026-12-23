/**
 * A **`CSSRuleList`** represents an ordered collection of read-only CSSRule objects.
 */
declare class CSSRuleList {

  /**
   * The **`length`** property of the CSSRuleList interface returns the number of CSSRule objects in the list.
   */
  length: number;

  /**
   * The **`item()`** method of the CSSRuleList interface returns the CSSRule object at the specified index or null if the specified index doesn't exist.
   */
  item(index: number): CSSRule | null;

  /**
   * Prototype shared by instances of `CSSRuleList`. Use it to inspect the instance API.
   */
  static prototype: CSSRuleList;

  /**
   * Construct an instance with `new CSSRuleList()`.
   *
   * A **`CSSRuleList`** represents an ordered collection of read-only CSSRule objects.
   */
  constructor();
}
