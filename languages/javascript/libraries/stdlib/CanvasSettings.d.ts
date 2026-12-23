/**
 * Options for canvas. Supported fields include `getContextAttributes`.
 */
declare class CanvasSettings {

  /**
   * The `CanvasRenderingContext2D.getContextAttributes()` method returns an object that contains attributes used by the context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/getContextAttributes)
   */
  getContextAttributes(): CanvasRenderingContext2DSettings;
}
