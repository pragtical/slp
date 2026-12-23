/**
 * A **`DOMRect`** describes the size and position of a rectangle.
 */
declare class DOMRect extends DOMRectReadOnly {

  /**
   * The **`height`** property of the DOMRect interface represents the height of the rectangle. The value can be negative.
   */
  height: number;

  /**
   * The **`width`** property of the DOMRect interface represents the width of the rectangle. The value can be negative.
   */
  width: number;

  /**
   * The **`x`** property of the DOMRect interface represents the x-coordinate of the rectangle, which is the horizontal distance between the viewport's left edge and the rectangle's origin.
   */
  x: number;

  /**
   * The **`y`** property of the DOMRect interface represents the y-coordinate of the rectangle, which is the vertical distance between the viewport's top edge and the rectangle's origin.
   */
  y: number;

  /**
   * Prototype shared by instances of `DOMRect`. Use it to inspect the instance API.
   */
  static prototype: DOMRect;

  /**
   * Construct an instance with `new DOMRect(x, y, width, height)`.
   *
   * A **`DOMRect`** describes the size and position of a rectangle.
   */
  constructor(x?: number, y?: number, width?: number, height?: number);

  /**
   * The **`fromRect()`** static method of the DOMRect object creates a new DOMRect object with a given location and dimensions.
   */
  static fromRect(other?: DOMRectInit): DOMRect;
}
