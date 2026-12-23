/**
 * The **`HTMLAllCollection`** interface represents a collection of all of the document's elements, accessible by index (like an array) and by the element's id. It is returned by the document.all property.
 */
declare class HTMLAllCollection {

  /**
   * The **`HTMLAllCollection.length`** property returns the number of items in this HTMLAllCollection.
   */
  length: number;

  /**
   * The **`item()`** method of the HTMLAllCollection interface returns the element located at the specified offset into the collection, or the element with the specified value for its id or name attribute.
   */
  item(nameOrIndex?: string): HTMLCollection | Element | null;

  /**
   * The **`namedItem()`** method of the HTMLAllCollection interface returns the first Element in the collection whose id or name attribute matches the specified name, or null if no element matches.
   */
  namedItem(name: string): HTMLCollection | Element | null;

  /**
   * Prototype shared by instances of `HTMLAllCollection`. Use it to inspect the instance API.
   */
  static prototype: HTMLAllCollection;

  /**
   * Construct an instance with `new HTMLAllCollection()`.
   *
   * The **`HTMLAllCollection`** interface represents a collection of all of the document's elements, accessible by index (like an array) and by the element's id. It is returned by the document.all property.
   */
  constructor();
}
