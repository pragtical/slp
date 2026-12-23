/**
 * Canvas user interface interface. Members include `drawFocusIfNeeded`.
 */
declare class CanvasUserInterface {

  /**
   * The `CanvasRenderingContext2D.drawFocusIfNeeded()` method of the Canvas 2D API draws a focus ring around the current or given path, if the specified element is focused.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/drawFocusIfNeeded)
   */
  drawFocusIfNeeded(element: Element): void;

  /**
   * The `CanvasRenderingContext2D.drawFocusIfNeeded()` method of the Canvas 2D API draws a focus ring around the current or given path, if the specified element is focused. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/drawFocusIfNeeded)
   */
  drawFocusIfNeeded(path: Path2D, element: Element): void;
}
