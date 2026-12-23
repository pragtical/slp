/**
 * Canvas transform interface. Members include `getTransform`, `resetTransform`, `rotate` and `scale`.
 */
declare class CanvasTransform {

  /**
   * The `CanvasRenderingContext2D.getTransform()` method of the Canvas 2D API retrieves the current transformation matrix being applied to the context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/getTransform)
   */
  getTransform(): DOMMatrix;

  /**
   * The `CanvasRenderingContext2D.resetTransform()` method of the Canvas 2D API resets the current transform to the identity matrix.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/resetTransform)
   */
  resetTransform(): void;

  /**
   * The `CanvasRenderingContext2D.rotate()` method of the Canvas 2D API adds a rotation to the transformation matrix.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/rotate)
   */
  rotate(angle: number): void;

  /**
   * The `CanvasRenderingContext2D.scale()` method of the Canvas 2D API adds a scaling transformation to the canvas units horizontally and/or vertically.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/scale)
   */
  scale(x: number, y: number): void;

  /**
   * The `CanvasRenderingContext2D.setTransform()` method of the Canvas 2D API resets (overrides) the current transformation to the identity matrix, and then invokes a transformation described by the arguments of this method. This lets you scale, rotate, translate (move), and skew the context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/setTransform)
   */
  setTransform(a: number, b: number, c: number, d: number, e: number, f: number): void;

  /**
   * The `CanvasRenderingContext2D.setTransform()` method of the Canvas 2D API resets (overrides) the current transformation to the identity matrix, and then invokes a transformation described by the arguments of this method. This lets you scale, rotate, translate (move), and skew the context. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/setTransform)
   */
  setTransform(transform?: DOMMatrix2DInit): void;

  /**
   * The `CanvasRenderingContext2D.transform()` method of the Canvas 2D API multiplies the current transformation with the matrix described by the arguments of this method. This lets you scale, rotate, translate (move), and skew the context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/transform)
   */
  transform(a: number, b: number, c: number, d: number, e: number, f: number): void;

  /**
   * The `CanvasRenderingContext2D.translate()` method of the Canvas 2D API adds a translation transformation to the current matrix.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/translate)
   */
  translate(x: number, y: number): void;
}
