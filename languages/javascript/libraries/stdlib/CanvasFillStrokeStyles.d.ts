/**
 * Canvas fill stroke styles interface. Members include `fillStyle`, `strokeStyle`, `createConicGradient` and `createLinearGradient`.
 */
declare class CanvasFillStrokeStyles {

  /**
   * The `CanvasRenderingContext2D.fillStyle` property of the Canvas 2D API specifies the color, gradient, or pattern to use inside shapes. The default style is `black`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fillStyle)
   */
  fillStyle: string | CanvasGradient | CanvasPattern;

  /**
   * The `CanvasRenderingContext2D.strokeStyle` property of the Canvas 2D API specifies the color, gradient, or pattern to use for the strokes (outlines) around shapes. The default is `black`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/strokeStyle)
   */
  strokeStyle: string | CanvasGradient | CanvasPattern;

  /**
   * The `CanvasRenderingContext2D.createConicGradient()` method of the Canvas 2D API creates a gradient around a point with given coordinates.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/createConicGradient)
   */
  createConicGradient(startAngle: number, x: number, y: number): CanvasGradient;

  /**
   * The `CanvasRenderingContext2D.createLinearGradient()` method of the Canvas 2D API creates a gradient along the line connecting two given coordinates.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/createLinearGradient)
   */
  createLinearGradient(x0: number, y0: number, x1: number, y1: number): CanvasGradient;

  /**
   * The `CanvasRenderingContext2D.createPattern()` method of the Canvas 2D API creates a pattern using the specified image and repetition. This method returns a `CanvasPattern`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/createPattern)
   */
  createPattern(image: CanvasImageSource, repetition: string | null): CanvasPattern | null;

  /**
   * The `CanvasRenderingContext2D.createRadialGradient()` method of the Canvas 2D API creates a radial gradient using the size and coordinates of two circles.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/createRadialGradient)
   */
  createRadialGradient(x0: number, y0: number, r0: number, x1: number, y1: number, r1: number): CanvasGradient;
}
