/**
 * Canvas compositing interface. Members include `globalAlpha` and `globalCompositeOperation`.
 */
declare class CanvasCompositing {

  /**
   * The `CanvasRenderingContext2D.globalAlpha` property of the Canvas 2D API specifies the alpha (transparency) value that is applied to shapes and images before they are drawn onto the canvas.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/globalAlpha)
   */
  globalAlpha: number;

  /**
   * The `CanvasRenderingContext2D.globalCompositeOperation` property of the Canvas 2D API sets the type of compositing operation to apply when drawing new shapes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/globalCompositeOperation)
   */
  globalCompositeOperation: GlobalCompositeOperation;
}
