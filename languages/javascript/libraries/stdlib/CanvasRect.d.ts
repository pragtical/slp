/**
 * Canvas rect interface. Members include `clearRect`, `fillRect` and `strokeRect`.
 */
declare class CanvasRect {

  /**
   * The `CanvasRenderingContext2D.clearRect()` method of the Canvas 2D API erases the pixels in a rectangular area by setting them to transparent black.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/clearRect)
   */
  clearRect(x: number, y: number, w: number, h: number): void;

  /**
   * The `CanvasRenderingContext2D.fillRect()` method of the Canvas 2D API draws a rectangle that is filled according to the current `fillStyle`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fillRect)
   */
  fillRect(x: number, y: number, w: number, h: number): void;

  /**
   * The `CanvasRenderingContext2D.strokeRect()` method of the Canvas 2D API draws a rectangle that is stroked (outlined) according to the current `strokeStyle` and other context settings.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/strokeRect)
   */
  strokeRect(x: number, y: number, w: number, h: number): void;
}
