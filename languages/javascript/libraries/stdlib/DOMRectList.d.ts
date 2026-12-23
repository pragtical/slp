/**
 * The **`DOMRectList`** interface represents a collection of DOMRect objects, typically used to hold the rectangles associated with a particular element, like bounding boxes returned by methods such as getClientRects(). It provides access to each rectangle in the list via its index, along with a length property that indicates the total number of rectangles in the list.
 */
declare class DOMRectList {

  /**
   * The read-only **`length`** property of the DOMRectList interface returns the number of DOMRect objects in the list.
   */
  length: number;

  /**
   * The DOMRectList method **`item()`** returns the DOMRect at the specified index within the list, or null if the index is out of range.
   */
  item(index: number): DOMRect | null;

  /**
   * Prototype shared by instances of `DOMRectList`. Use it to inspect the instance API.
   */
  static prototype: DOMRectList;

  /**
   * Construct an instance with `new DOMRectList()`.
   *
   * The **`DOMRectList`** interface represents a collection of DOMRect objects, typically used to hold the rectangles associated with a particular element, like bounding boxes returned by methods such as getClientRects(). It provides access to each rectangle in the list via its index, along with a length property that indicates the total number of rectangles in the list.
   */
  constructor();
}
