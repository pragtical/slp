/**
 * An object implementing the **`StyleSheet`** interface represents a single style sheet. CSS style sheets will further implement the more specialized CSSStyleSheet interface.
 */
declare class StyleSheet {

  /**
   * The **`disabled`** property of the StyleSheet interface determines whether the style sheet is prevented from applying to the document.
   */
  disabled: boolean;

  /**
   * The **`href`** property of the StyleSheet interface returns the location of the style sheet.
   */
  href: string | null;

  /**
   * The read-only **`media`** property of the StyleSheet interface contains a MediaList object representing the intended destination media for style information.
   */
  media: MediaList;

  /**
   * The **`ownerNode`** property of the StyleSheet interface returns the node that associates this style sheet with the document.
   */
  ownerNode: Element | ProcessingInstruction | null;

  /**
   * The **`parentStyleSheet`** property of the StyleSheet interface returns the style sheet, if any, that is including the given style sheet.
   */
  parentStyleSheet: CSSStyleSheet | null;

  /**
   * The **`title`** property of the StyleSheet interface returns the advisory title of the current style sheet.
   */
  title: string | null;

  /**
   * The **`type`** property of the StyleSheet interface specifies the style sheet language for the given style sheet.
   */
  type: string;

  /**
   * Prototype shared by instances of `StyleSheet`. Use it to inspect the instance API.
   */
  static prototype: StyleSheet;

  /**
   * Construct an instance with `new StyleSheet()`.
   *
   * An object implementing the **`StyleSheet`** interface represents a single style sheet. CSS style sheets will further implement the more specialized CSSStyleSheet interface.
   */
  constructor();
}
