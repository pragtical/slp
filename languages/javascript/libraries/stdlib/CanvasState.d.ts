/**
 * Canvas state interface. Members include `isContextLost`, `reset`, `restore` and `save`.
 */
declare class CanvasState {

  /**
   * The `CanvasRenderingContext2D.isContextLost()` method of the Canvas 2D API returns `true` if the rendering context is lost (and has not yet been reset). This might occur due to driver crashes, running out of memory, and so on.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/isContextLost)
   */
  isContextLost(): boolean;

  /**
   * The `CanvasRenderingContext2D.reset()` method of the Canvas 2D API resets the rendering context to its default state, allowing it to be reused for drawing something else without having to explicitly reset all the properties.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/reset)
   */
  reset(): void;

  /**
   * The `CanvasRenderingContext2D.restore()` method of the Canvas 2D API restores the most recently saved canvas state by popping the top entry in the drawing state stack. If there is no saved state, this method does nothing.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/restore)
   */
  restore(): void;

  /**
   * The `CanvasRenderingContext2D.save()` method of the Canvas 2D API saves the entire state of the canvas by pushing the current state onto a stack.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/save)
   */
  save(): void;
}
