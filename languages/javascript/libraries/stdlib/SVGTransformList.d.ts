/**
 * The **`SVGTransformList`** interface defines a list of SVGTransform objects.
 */
declare class SVGTransformList {

  /**
   * The **`length`** read-only property of the SVGTransformList interface represents the number of items in the list.
   */
  length: number;

  /**
   * The **`numberOfItems`** read-only property of the SVGTransformList interface represents the number of items in the list.
   */
  numberOfItems: number;

  /**
   * The **`appendItem()`** method of the SVGTransformList interface inserts a new item at the end of the list.
   */
  appendItem(newItem: SVGTransform): SVGTransform;

  /**
   * The **`clear()`** method of the SVGTransformList interface clears all existing current items from the list, with the result being an empty list.
   */
  clear(): void;

  /**
   * The **`consolidate()`** method of the SVGTransformList interface consolidates the list of separate SVGTransform objects by multiplying the equivalent transformation matrices together to result in a list consisting of a single SVGTransform object of type SVG_TRANSFORM_MATRIX.
   */
  consolidate(): SVGTransform | null;

  /**
   * The **`createSVGTransformFromMatrix()`** method of the SVGTransformList interface creates an SVGTransform object which is initialized to a transform of type SVG_TRANSFORM_MATRIX and whose values are the given matrix.
   */
  createSVGTransformFromMatrix(matrix?: DOMMatrix2DInit): SVGTransform;

  /**
   * The **`getItem()`** method of the SVGTransformList interface returns the specified item from the list.
   */
  getItem(index: number): SVGTransform;

  /**
   * The **`initialize()`** method of the SVGTransformList interface clears all existing current items from the list and re-initializes the list to hold the single item specified by the parameter.
   */
  initialize(newItem: SVGTransform): SVGTransform;

  /**
   * The **`insertItemBefore()`** method of the SVGTransformList interface inserts a new item into the list at the specified position.
   */
  insertItemBefore(newItem: SVGTransform, index: number): SVGTransform;

  /**
   * The **`removeItem()`** method of the SVGTransformList interface removes an existing item from the list.
   */
  removeItem(index: number): SVGTransform;

  /**
   * The **`replaceItem()`** method of the SVGTransformList interface replaces an existing item in the list with a new item.
   */
  replaceItem(newItem: SVGTransform, index: number): SVGTransform;

  /**
   * Prototype shared by instances of `SVGTransformList`. Use it to inspect the instance API.
   */
  static prototype: SVGTransformList;

  /**
   * Construct an instance with `new SVGTransformList()`.
   *
   * The **`SVGTransformList`** interface defines a list of SVGTransform objects.
   */
  constructor();
}
