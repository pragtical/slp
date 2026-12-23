/**
 * The **`HTMLOptionsCollection`** interface represents a collection of <option> HTML elements (in document order) and offers methods and properties for selecting from the list as well as optionally altering its items. This object is returned only by the options property of select.
 */
declare class HTMLOptionsCollection extends HTMLCollectionOf {

  /**
   * The **`length`** property of the HTMLOptionsCollection interface returns the number of <option> elements in the collection. The property can get or set the size of the collection.
   */
  length: number;

  /**
   * The **`selectedIndex`** property of the HTMLOptionsCollection interface is the numeric index of the first selected <option> element, if any, or −1 if no <option> is selected. Setting this property selects the option at that index and deselects all other options in this collection, while setting it to -1 deselects any currently selected elements. It is exactly equivalent to the selectedIndex property of the HTMLSelectElement that owns this collection.
   */
  selectedIndex: number;

  /**
   * The **`add()`** method of the HTMLOptionsCollection interface adds an HTMLOptionElement or HTMLOptGroupElement to this HTMLOptionsCollection.
   */
  add(element: HTMLOptionElement | HTMLOptGroupElement, before?: HTMLElement | number | null): void;

  /**
   * The **`remove()`** method of the HTMLOptionsCollection interface removes the <option> element specified by the index from this collection.
   */
  remove(index: number): void;

  /**
   * Prototype shared by instances of `HTMLOptionsCollection`. Use it to inspect the instance API.
   */
  static prototype: HTMLOptionsCollection;

  /**
   * Construct an instance with `new HTMLOptionsCollection()`.
   *
   * The **`HTMLOptionsCollection`** interface represents a collection of <option> HTML elements (in document order) and offers methods and properties for selecting from the list as well as optionally altering its items. This object is returned only by the options property of select.
   */
  constructor();
}
