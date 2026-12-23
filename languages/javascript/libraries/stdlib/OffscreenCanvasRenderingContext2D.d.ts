/**
 * The **`OffscreenCanvasRenderingContext2D`** interface is a CanvasRenderingContext2D rendering context for drawing to the bitmap of an OffscreenCanvas object. It is similar to the CanvasRenderingContext2D object, with the following differences:
 */
declare class OffscreenCanvasRenderingContext2D extends CanvasCompositing,CanvasDrawImage,CanvasDrawPath,CanvasFillStrokeStyles,CanvasFilters,CanvasImageData,CanvasImageSmoothing,CanvasPath,CanvasPathDrawingStyles,CanvasRect,CanvasShadowStyles,CanvasState,CanvasText,CanvasTextDrawingStyles,CanvasTransform {

  /**
   * The `CanvasRenderingContext2D.canvas` property, part of the Canvas API, is a read-only reference to the `HTMLCanvasElement` object that is associated with a given context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/canvas)
   */
  canvas: OffscreenCanvas;

  /**
   * Prototype shared by instances of `OffscreenCanvasRenderingContext2D`. Use it to inspect the instance API.
   */
  static prototype: OffscreenCanvasRenderingContext2D;

  /**
   * Construct an instance with `new OffscreenCanvasRenderingContext2D()`.
   *
   * The **`OffscreenCanvasRenderingContext2D`** interface is a CanvasRenderingContext2D rendering context for drawing to the bitmap of an OffscreenCanvas object. It is similar to the CanvasRenderingContext2D object, with the following differences:
   */
  constructor();
}
