/**
 * The **`CSSMediaRule`** interface represents a single CSS
 */
declare class CSSMediaRule extends CSSConditionRule {

  /**
   * The read-only **`media`** property of the CSSMediaRule interface contains a MediaList object representing the media query list of the
   */
  media: MediaList;

  /**
   * Prototype shared by instances of `CSSMediaRule`. Use it to inspect the instance API.
   */
  static prototype: CSSMediaRule;

  /**
   * Construct an instance with `new CSSMediaRule()`.
   *
   * The **`CSSMediaRule`** interface represents a single CSS
   */
  constructor();
}
