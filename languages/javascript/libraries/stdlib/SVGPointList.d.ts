/**
 * The **`SVGPointList`** interface represents a list of DOMPoint objects.
 */
declare class SVGPointList {

  /**
   * The **`length`** read-only property of the SVGPointList interface returns the number of items in the list.
   */
  length: number;

  /**
   * The **`numberOfItems`** read-only property of the SVGPointList interface returns the number of items in the list.
   */
  numberOfItems: number;

  /**
   * The **`appendItem()`** method of the SVGPointList interface adds a DOMPoint to the end of the list.
   */
  appendItem(newItem: DOMPoint): DOMPoint;

  /**
   * The **`clear()`** method of the SVGPointList interface removes all items from the list.
   */
  clear(): void;

  /**
   * The **`getItem()`** method of the SVGPointList interface gets one item from the list at the specified index.
   */
  getItem(index: number): DOMPoint;

  /**
   * The **`initialize()`** method of the SVGPointList interface clears the list then adds a single new DOMPoint object to the list.
   */
  initialize(newItem: DOMPoint): DOMPoint;

  /**
   * The **`insertItemBefore()`** method of the SVGPointList interface inserts a DOMPoint before another item in the list.
   */
  insertItemBefore(newItem: DOMPoint, index: number): DOMPoint;

  /**
   * The **`removeItem()`** method of the SVGPointList interface removes a DOMPoint from the list.
   */
  removeItem(index: number): DOMPoint;

  /**
   * The **`replaceItem()`** method of the SVGPointList interface replaces a DOMPoint in the list.
   */
  replaceItem(newItem: DOMPoint, index: number): DOMPoint;

  /**
   * Prototype shared by instances of `SVGPointList`. Use it to inspect the instance API.
   */
  static prototype: SVGPointList;

  /**
   * Construct an instance with `new SVGPointList()`.
   *
   * The **`SVGPointList`** interface represents a list of DOMPoint objects.
   */
  constructor();
}
