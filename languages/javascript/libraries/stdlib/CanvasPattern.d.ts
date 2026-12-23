/**
 * The **`CanvasPattern`** interface represents an opaque object describing a pattern, based on an image, a canvas, or a video, created by the CanvasRenderingContext2D.createPattern() method.
 */
declare class CanvasPattern {

  /**
   * The **`CanvasPattern.setTransform()`** method uses a DOMMatrix object as the pattern's transformation matrix and invokes it on the pattern.
   */
  setTransform(transform?: DOMMatrix2DInit): void;

  /**
   * Prototype shared by instances of `CanvasPattern`. Use it to inspect the instance API.
   */
  static prototype: CanvasPattern;

  /**
   * Construct an instance with `new CanvasPattern()`.
   *
   * The **`CanvasPattern`** interface represents an opaque object describing a pattern, based on an image, a canvas, or a video, created by the CanvasRenderingContext2D.createPattern() method.
   */
  constructor();
}
