/**
 * The **`StyleSheetList`** interface represents a list of CSSStyleSheet objects. An instance of this object can be returned by Document.styleSheets.
 */
declare class StyleSheetList {

  /**
   * The **`length`** read-only property of the StyleSheetList interface returns the number of CSSStyleSheet objects in the collection.
   */
  length: number;

  /**
   * The **`item()`** method of the StyleSheetList interface returns a single CSSStyleSheet object.
   */
  item(index: number): CSSStyleSheet | null;

  /**
   * Prototype shared by instances of `StyleSheetList`. Use it to inspect the instance API.
   */
  static prototype: StyleSheetList;

  /**
   * Construct an instance with `new StyleSheetList()`.
   *
   * The **`StyleSheetList`** interface represents a list of CSSStyleSheet objects. An instance of this object can be returned by Document.styleSheets.
   */
  constructor();
}
