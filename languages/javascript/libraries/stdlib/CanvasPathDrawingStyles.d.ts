/**
 * Canvas path drawing styles interface. Members include `lineCap`, `lineDashOffset`, `lineJoin` and `lineWidth`.
 */
declare class CanvasPathDrawingStyles {

  /**
   * The `CanvasRenderingContext2D.lineCap` property of the Canvas 2D API determines the shape used to draw the end points of lines.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/lineCap)
   */
  lineCap: CanvasLineCap;

  /**
   * The `CanvasRenderingContext2D.lineDashOffset` property of the Canvas 2D API sets the line dash offset, or "phase."
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/lineDashOffset)
   */
  lineDashOffset: number;

  /**
   * The `CanvasRenderingContext2D.lineJoin` property of the Canvas 2D API determines the shape used to join two line segments where they meet.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/lineJoin)
   */
  lineJoin: CanvasLineJoin;

  /**
   * The `CanvasRenderingContext2D.lineWidth` property of the Canvas 2D API sets the thickness of lines.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/lineWidth)
   */
  lineWidth: number;

  /**
   * The `CanvasRenderingContext2D.miterLimit` property of the Canvas 2D API sets the miter limit ratio.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/miterLimit)
   */
  miterLimit: number;

  /**
   * The `getLineDash()` method of the Canvas 2D API's `CanvasRenderingContext2D` interface gets the current line dash pattern.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/getLineDash)
   */
  getLineDash(): number[];

  /**
   * The `setLineDash()` method of the Canvas 2D API's `CanvasRenderingContext2D` interface sets the line dash pattern used when stroking lines. It uses an array of values that specify alternating lengths of lines and gaps which describe the pattern.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/setLineDash)
   */
  setLineDash(segments: number[]): void;

  /**
   * The `setLineDash()` method of the Canvas 2D API's `CanvasRenderingContext2D` interface sets the line dash pattern used when stroking lines. It uses an array of values that specify alternating lengths of lines and gaps which describe the pattern.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/setLineDash)
   */
  setLineDash(segments: Iterable<number>): void;
}
