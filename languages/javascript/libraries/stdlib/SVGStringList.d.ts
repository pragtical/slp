/**
 * The **`SVGStringList`** interface defines a list of strings.
 */
declare class SVGStringList {

  /**
   * The **`length`** property of the SVGStringList interface returns the number of items in the list. It is an alias of numberOfItems to make SVG lists more array-like.
   */
  length: number;

  /**
   * The **`numberOfItems`** property of the SVGStringList interface returns the number of items in the list. length is an alias of it.
   */
  numberOfItems: number;

  /**
   * The **`appendItem()`** method of the SVGStringList interface inserts a new item at the end of the list. If the given item is already in a list, it is removed from its previous list before it is inserted into this list. The inserted item is the item itself and not a copy.
   */
  appendItem(newItem: string): string;

  /**
   * The **`clear()`** method of the SVGStringList interface clears all existing items from the list, with the result being an empty list.
   */
  clear(): void;

  /**
   * The **`getItem()`** method of the SVGStringList interface returns the specified item from the list. The returned item is the item itself and not a copy. Any changes made to the item are immediately reflected in the list. The first item is indexed 0.
   */
  getItem(index: number): string;

  /**
   * The **`initialize()`** method of the SVGStringList interface clears all existing items from the list and re-initializes the list to hold the single item specified by the parameter. If the inserted item is already in a list, it is removed from its previous list before it is inserted into this list. The inserted item is the item itself and not a copy. The return value is the item inserted into the list.
   */
  initialize(newItem: string): string;

  /**
   * The **`insertItemBefore()`** method of the SVGStringList interface inserts a new item into the list at the specified position. The first item is indexed 0. The inserted item is the item itself and not a copy.
   */
  insertItemBefore(newItem: string, index: number): string;

  /**
   * The **`removeItem()`** method of the SVGStringList interface removes an existing item at the given index from the list.
   */
  removeItem(index: number): string;

  /**
   * The **`replaceItem()`** method of the SVGStringList interface replaces an existing item in the list with a new item. The inserted item is the item itself and not a copy.
   */
  replaceItem(newItem: string, index: number): string;

  /**
   * Prototype shared by instances of `SVGStringList`. Use it to inspect the instance API.
   */
  static prototype: SVGStringList;

  /**
   * Construct an instance with `new SVGStringList()`.
   *
   * The **`SVGStringList`** interface defines a list of strings.
   */
  constructor();
}
