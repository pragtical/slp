/**
 * The **`Path2D`** interface of the Canvas 2D API is used to declare a path that can then be used on a CanvasRenderingContext2D object. The path methods of the CanvasRenderingContext2D interface are also present on this interface, which gives you the convenience of being able to retain and replay your path whenever desired.
 */
declare class Path2D extends CanvasPath {

  /**
   * The **`Path2D.addPath()`** method of the Canvas 2D API adds one Path2D object to another Path2D object.
   */
  addPath(path: Path2D, transform?: DOMMatrix2DInit): void;

  /**
   * Prototype shared by instances of `Path2D`. Use it to inspect the instance API.
   */
  static prototype: Path2D;

  /**
   * Construct an instance with `new Path2D(path)`.
   *
   * The **`Path2D`** interface of the Canvas 2D API is used to declare a path that can then be used on a CanvasRenderingContext2D object. The path methods of the CanvasRenderingContext2D interface are also present on this interface, which gives you the convenience of being able to retain and replay your path whenever desired.
   */
  constructor(path?: Path2D | string);
}
