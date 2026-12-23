/**
 * The **`DOMRectReadOnly`** interface specifies the standard properties (also used by DOMRect) to define a rectangle whose properties are immutable.
 */
declare class DOMRectReadOnly {

  /**
   * The **`bottom`** read-only property of the DOMRectReadOnly interface returns the bottom coordinate value of the DOMRect. (Has the same value as y + height, or y if height is negative.)
   */
  bottom: number;

  /**
   * The **`height`** read-only property of the DOMRectReadOnly interface represents the height of the DOMRect.
   */
  height: number;

  /**
   * The **`left`** read-only property of the DOMRectReadOnly interface returns the left coordinate value of the DOMRect. (Has the same value as x, or x + width if width is negative.)
   */
  left: number;

  /**
   * The **`right`** read-only property of the DOMRectReadOnly interface returns the right coordinate value of the DOMRect. (Has the same value as x + width, or x if width is negative.)
   */
  right: number;

  /**
   * The **`top`** read-only property of the DOMRectReadOnly interface returns the top coordinate value of the DOMRect. (Has the same value as y, or y + height if height is negative.)
   */
  top: number;

  /**
   * The **`width`** read-only property of the DOMRectReadOnly interface represents the width of the DOMRect.
   */
  width: number;

  /**
   * The **`x`** read-only property of the DOMRectReadOnly interface represents the x coordinate of the DOMRect's origin.
   */
  x: number;

  /**
   * The **`y`** read-only property of the DOMRectReadOnly interface represents the y coordinate of the DOMRect's origin.
   */
  y: number;

  /**
   * The DOMRectReadOnly method **`toJSON()`** returns a JSON representation of the DOMRectReadOnly object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `DOMRectReadOnly`. Use it to inspect the instance API.
   */
  static prototype: DOMRectReadOnly;

  /**
   * Construct an instance with `new DOMRectReadOnly(x, y, width, height)`.
   *
   * The **`DOMRectReadOnly`** interface specifies the standard properties (also used by DOMRect) to define a rectangle whose properties are immutable.
   */
  constructor(x?: number, y?: number, width?: number, height?: number);

  /**
   * The **`fromRect()`** static method of the DOMRectReadOnly object creates a new DOMRectReadOnly object with a given location and dimensions.
   */
  static fromRect(other?: DOMRectInit): DOMRectReadOnly;
}
