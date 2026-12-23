/**
 * Canvas text drawing styles interface. Members include `direction`, `font`, `fontKerning` and `fontStretch`.
 */
declare class CanvasTextDrawingStyles {

  /**
   * The `CanvasRenderingContext2D.direction` property of the Canvas 2D API specifies the current text direction used to draw text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/direction)
   */
  direction: CanvasDirection;

  /**
   * The `CanvasRenderingContext2D.font` property of the Canvas 2D API specifies the current text style to use when drawing text. This string uses the same syntax as the CSS font specifier.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/font)
   */
  font: string;

  /**
   * The `CanvasRenderingContext2D.fontKerning` property of the Canvas API specifies how font kerning information is used.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fontKerning)
   */
  fontKerning: CanvasFontKerning;

  /**
   * The `CanvasRenderingContext2D.fontStretch` property of the Canvas API specifies how the font may be expanded or condensed when drawing text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fontStretch)
   */
  fontStretch: CanvasFontStretch;

  /**
   * The `CanvasRenderingContext2D.fontVariantCaps` property of the Canvas API specifies an alternative capitalization of the rendered text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fontVariantCaps)
   */
  fontVariantCaps: CanvasFontVariantCaps;

  /**
   * The `CanvasRenderingContext2D.letterSpacing` property of the Canvas API specifies the spacing between letters when drawing text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/letterSpacing)
   */
  letterSpacing: string;

  /**
   * The `CanvasRenderingContext2D.textAlign` property of the Canvas 2D API specifies the current text alignment used when drawing text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/textAlign)
   */
  textAlign: CanvasTextAlign;

  /**
   * The `CanvasRenderingContext2D.textBaseline` property of the Canvas 2D API specifies the current text baseline used when drawing text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/textBaseline)
   */
  textBaseline: CanvasTextBaseline;

  /**
   * The `CanvasRenderingContext2D.textRendering` property of the Canvas API provides information to the rendering engine about what to optimize for when rendering text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/textRendering)
   */
  textRendering: CanvasTextRendering;

  /**
   * The `CanvasRenderingContext2D.wordSpacing` property of the Canvas API specifies the spacing between words when drawing text.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/wordSpacing)
   */
  wordSpacing: string;
}
