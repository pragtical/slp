/**
 * The `HTMLCollection` interface represents a generic collection (array-like object similar to `arguments`) of elements (in document order) and offers methods and properties for selecting from the list.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/HTMLCollection)
 */
declare class HTMLCollection extends HTMLCollectionBase {

  /**
   * The **`namedItem()`** method of the HTMLCollection interface returns the first Element in the collection whose id or name attribute match the specified name, or null if no element matches.
   */
  namedItem(name: string): Element | null;

  /**
   * Prototype shared by instances of `HTMLCollection`. Use it to inspect the instance API.
   */
  static prototype: HTMLCollection;

  /**
   * Construct an instance with `new HTMLCollection()`.
   */
  constructor();
}
