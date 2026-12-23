/**
 * Canvas shadow styles interface. Members include `shadowBlur`, `shadowColor`, `shadowOffsetX` and `shadowOffsetY`.
 */
declare class CanvasShadowStyles {

  /**
   * The `CanvasRenderingContext2D.shadowBlur` property of the Canvas 2D API specifies the amount of blur applied to shadows. The default is `0` (no blur).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/shadowBlur)
   */
  shadowBlur: number;

  /**
   * The `CanvasRenderingContext2D.shadowColor` property of the Canvas 2D API specifies the color of shadows.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/shadowColor)
   */
  shadowColor: string;

  /**
   * The `CanvasRenderingContext2D.shadowOffsetX` property of the Canvas 2D API specifies the distance that shadows will be offset horizontally.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/shadowOffsetX)
   */
  shadowOffsetX: number;

  /**
   * The `CanvasRenderingContext2D.shadowOffsetY` property of the Canvas 2D API specifies the distance that shadows will be offset vertically.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/shadowOffsetY)
   */
  shadowOffsetY: number;
}
