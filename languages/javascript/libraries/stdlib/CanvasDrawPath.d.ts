/**
 * Canvas draw path interface. Members include `beginPath`, `clip`, `fill` and `isPointInPath`.
 */
declare class CanvasDrawPath {

  /**
   * The `CanvasRenderingContext2D.beginPath()` method of the Canvas 2D API starts a new path by emptying the list of sub-paths. Call this method when you want to create a new path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/beginPath)
   */
  beginPath(): void;

  /**
   * The `CanvasRenderingContext2D.clip()` method of the Canvas 2D API turns the current or given path into the current clipping region. The previous clipping region, if any, is intersected with the current or given path to create the new clipping region.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/clip)
   */
  clip(fillRule?: CanvasFillRule): void;

  /**
   * The `CanvasRenderingContext2D.clip()` method of the Canvas 2D API turns the current or given path into the current clipping region. The previous clipping region, if any, is intersected with the current or given path to create the new clipping region. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/clip)
   */
  clip(path: Path2D, fillRule?: CanvasFillRule): void;

  /**
   * The `CanvasRenderingContext2D.fill()` method of the Canvas 2D API fills the current or given path with the current `fillStyle`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fill)
   */
  fill(fillRule?: CanvasFillRule): void;

  /**
   * The `CanvasRenderingContext2D.fill()` method of the Canvas 2D API fills the current or given path with the current `fillStyle`. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fill)
   */
  fill(path: Path2D, fillRule?: CanvasFillRule): void;

  /**
   * The `CanvasRenderingContext2D.isPointInPath()` method of the Canvas 2D API reports whether or not the specified point is contained in the current path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/isPointInPath)
   */
  isPointInPath(x: number, y: number, fillRule?: CanvasFillRule): boolean;

  /**
   * The `CanvasRenderingContext2D.isPointInPath()` method of the Canvas 2D API reports whether or not the specified point is contained in the current path. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/isPointInPath)
   */
  isPointInPath(path: Path2D, x: number, y: number, fillRule?: CanvasFillRule): boolean;

  /**
   * The `CanvasRenderingContext2D.isPointInStroke()` method of the Canvas 2D API reports whether or not the specified point is inside the area contained by the stroking of a path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/isPointInStroke)
   */
  isPointInStroke(x: number, y: number): boolean;

  /**
   * The `CanvasRenderingContext2D.isPointInStroke()` method of the Canvas 2D API reports whether or not the specified point is inside the area contained by the stroking of a path. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/isPointInStroke)
   */
  isPointInStroke(path: Path2D, x: number, y: number): boolean;

  /**
   * The `CanvasRenderingContext2D.stroke()` method of the Canvas 2D API strokes (outlines) the current or given path with the current stroke style.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/stroke)
   */
  stroke(): void;

  /**
   * The `CanvasRenderingContext2D.stroke()` method of the Canvas 2D API strokes (outlines) the current or given path with the current stroke style. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/stroke)
   */
  stroke(path: Path2D): void;
}
