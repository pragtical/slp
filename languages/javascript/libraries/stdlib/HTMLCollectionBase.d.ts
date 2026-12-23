/**
 * The **`HTMLCollection`** interface represents a generic collection (array-like object similar to arguments) of elements (in document order) and offers methods and properties for selecting from the list.
 */
declare class HTMLCollectionBase {

  /**
   * The **`HTMLCollection.length`** property returns the number of items in a HTMLCollection.
   */
  length: number;

  /**
   * The HTMLCollection method **`item()`** returns the element located at the specified offset into the collection.
   */
  item(index: number): Element | null;
}
