/**
 * A **`DOMPoint`** object represents a 2D or 3D point in a coordinate system; it includes values for the coordinates in up to three dimensions, as well as an optional perspective value. DOMPoint is based on DOMPointReadOnly but allows its properties' values to be changed.
 */
declare class DOMPoint extends DOMPointReadOnly {

  /**
   * The DOMPoint interface's **`w`** property holds the point's perspective value, w, for a point in space.
   */
  w: number;

  /**
   * The DOMPoint interface's **`x`** property holds the horizontal coordinate, x, for a point in space.
   */
  x: number;

  /**
   * The DOMPoint interface's **`y`** property holds the vertical coordinate, y, for a point in space.
   */
  y: number;

  /**
   * The DOMPoint interface's **`z`** property specifies the depth coordinate of a point in space.
   */
  z: number;

  /**
   * Prototype shared by instances of `DOMPoint`. Use it to inspect the instance API.
   */
  static prototype: DOMPoint;

  /**
   * Construct an instance with `new DOMPoint(x, y, z, w)`.
   *
   * A **`DOMPoint`** object represents a 2D or 3D point in a coordinate system; it includes values for the coordinates in up to three dimensions, as well as an optional perspective value. DOMPoint is based on DOMPointReadOnly but allows its properties' values to be changed.
   */
  constructor(x?: number, y?: number, z?: number, w?: number);

  /**
   * The **`fromPoint()`** static method of the DOMPoint interface creates and returns a new mutable DOMPoint object given a source point.
   */
  static fromPoint(other?: DOMPointInit): DOMPoint;
}
