/**
 * The **`CSSImportRule`** interface represents an
 */
declare class CSSImportRule extends CSSRule {

  /**
   * The read-only **`href`** property of the CSSImportRule interface returns the URL specified by the
   */
  href: string;

  /**
   * The read-only **`layerName`** property of the CSSImportRule interface returns the name of the cascade layer created by the
   */
  layerName: string | null;

  /**
   * The read-only **`media`** property of the CSSImportRule interface returns a MediaList object representing the media query list of the
   */
  media: MediaList;

  /**
   * The read-only **`styleSheet`** property of the CSSImportRule interface returns the CSS Stylesheet specified by the
   */
  styleSheet: CSSStyleSheet | null;

  /**
   * The read-only **`supportsText`** property of the CSSImportRule interface returns the supports condition specified by the
   */
  supportsText: string | null;

  /**
   * Prototype shared by instances of `CSSImportRule`. Use it to inspect the instance API.
   */
  static prototype: CSSImportRule;

  /**
   * Construct an instance with `new CSSImportRule()`.
   *
   * The **`CSSImportRule`** interface represents an
   */
  constructor();
}
