/**
 * The **`DOMPointReadOnly`** interface specifies the coordinate and perspective fields used by DOMPoint to define a 2D or 3D point in a coordinate system.
 */
declare class DOMPointReadOnly {

  /**
   * The DOMPointReadOnly interface's **`w`** property holds the point's perspective value, w, for a read-only point in space.
   */
  w: number;

  /**
   * The DOMPointReadOnly interface's **`x`** property holds the horizontal coordinate, x, for a read-only point in space. This property cannot be changed by JavaScript code in this read-only version of the DOMPoint object.
   */
  x: number;

  /**
   * The DOMPointReadOnl**`y`** interface's y property holds the vertical coordinate, y, for a read-only point in space.
   */
  y: number;

  /**
   * The DOMPointReadOnly interface's **`z`** property holds the depth coordinate, z, for a read-only point in space.
   */
  z: number;

  /**
   * The **`matrixTransform()`** method of the DOMPointReadOnly interface applies a matrix transform specified as an object to the DOMPointReadOnly object, creating and returning a new DOMPointReadOnly object. Neither the matrix nor the point are altered.
   */
  matrixTransform(matrix?: DOMMatrixInit): DOMPoint;

  /**
   * The DOMPointReadOnly method **`toJSON()`** returns an object giving the JSON form of the point object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `DOMPointReadOnly`. Use it to inspect the instance API.
   */
  static prototype: DOMPointReadOnly;

  /**
   * Construct an instance with `new DOMPointReadOnly(x, y, z, w)`.
   *
   * The **`DOMPointReadOnly`** interface specifies the coordinate and perspective fields used by DOMPoint to define a 2D or 3D point in a coordinate system.
   */
  constructor(x?: number, y?: number, z?: number, w?: number);

  /**
   * The static DOMPointReadOnly method **`fromPoint()`** creates and returns a new DOMPointReadOnly object given a source point.
   */
  static fromPoint(other?: DOMPointInit): DOMPointReadOnly;
}
