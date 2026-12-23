/**
 * Canvas path interface. Members include `arc`, `arcTo`, `bezierCurveTo` and `closePath`.
 */
declare class CanvasPath {

  /**
   * The `CanvasRenderingContext2D.arc()` method of the Canvas 2D API adds a circular arc to the current sub-path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/arc)
   */
  arc(x: number, y: number, radius: number, startAngle: number, endAngle: number, counterclockwise?: boolean): void;

  /**
   * The `CanvasRenderingContext2D.arcTo()` method of the Canvas 2D API adds a circular arc to the current sub-path, using the given control points and radius. The arc is automatically connected to the path's latest point with a straight line if necessary, for example if the starting point and control points are in a line.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/arcTo)
   */
  arcTo(x1: number, y1: number, x2: number, y2: number, radius: number): void;

  /**
   * The `CanvasRenderingContext2D.bezierCurveTo()` method of the Canvas 2D API adds a cubic Bézier curve to the current sub-path. It requires three points: the first two are control points and the third one is the end point. The starting point is the latest point in the current path, which can be changed using `moveTo()` before creating the Bézier curve.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/bezierCurveTo)
   */
  bezierCurveTo(cp1x: number, cp1y: number, cp2x: number, cp2y: number, x: number, y: number): void;

  /**
   * The `CanvasRenderingContext2D.closePath()` method of the Canvas 2D API attempts to add a straight line from the current point to the start of the current sub-path. If the shape has already been closed or has only one point, this function does nothing.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/closePath)
   */
  closePath(): void;

  /**
   * The `CanvasRenderingContext2D.ellipse()` method of the Canvas 2D API adds an elliptical arc to the current sub-path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/ellipse)
   */
  ellipse(x: number, y: number, radiusX: number, radiusY: number, rotation: number, startAngle: number, endAngle: number, counterclockwise?: boolean): void;

  /**
   * The `CanvasRenderingContext2D` method `lineTo()`, part of the Canvas 2D API, adds a straight line to the current sub-path by connecting the sub-path's last point to the specified `(x, y)` coordinates.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/lineTo)
   */
  lineTo(x: number, y: number): void;

  /**
   * The `CanvasRenderingContext2D.moveTo()` method of the Canvas 2D API begins a new sub-path at the point specified by the given `(x, y)` coordinates.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/moveTo)
   */
  moveTo(x: number, y: number): void;

  /**
   * The `CanvasRenderingContext2D.quadraticCurveTo()` method of the Canvas 2D API adds a quadratic Bézier curve to the current sub-path. It requires two points: the first one is a control point and the second one is the end point. The starting point is the latest point in the current path, which can be changed using `moveTo()` before creating the quadratic Bézier curve.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/quadraticCurveTo)
   */
  quadraticCurveTo(cpx: number, cpy: number, x: number, y: number): void;

  /**
   * The `CanvasRenderingContext2D.rect()` method of the Canvas 2D API adds a rectangle to the current path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/rect)
   */
  rect(x: number, y: number, w: number, h: number): void;

  /**
   * The `CanvasRenderingContext2D.roundRect()` method of the Canvas 2D API adds a rounded rectangle to the current path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/roundRect)
   */
  roundRect(x: number, y: number, w: number, h: number, radii?: number | DOMPointInit | (number | DOMPointInit)[]): void;

  /**
   * The `CanvasRenderingContext2D.roundRect()` method of the Canvas 2D API adds a rounded rectangle to the current path.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/roundRect)
   */
  roundRect(x: number, y: number, w: number, h: number, radii?: number | DOMPointInit | Iterable<number | DOMPointInit>): void;
}
