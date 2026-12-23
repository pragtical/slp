/**
 * Canvas text interface. Members include `fillText`, `measureText` and `strokeText`.
 */
declare class CanvasText {

  /**
   * The `CanvasRenderingContext2D` method `fillText()`, part of the Canvas 2D API, draws a text string at the specified coordinates, filling the string's characters with the current `fillStyle`. An optional parameter allows specifying a maximum width for the rendered text, which the `user agent` will achieve by condensing the text or by using a lower font size.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/fillText)
   */
  fillText(text: string, x: number, y: number, maxWidth?: number): void;

  /**
   * The `CanvasRenderingContext2D.measureText()` method returns a `TextMetrics` object that contains information about the measured text (such as its width, for example).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/measureText)
   */
  measureText(text: string): TextMetrics;

  /**
   * The `CanvasRenderingContext2D` method `strokeText()`, part of the Canvas 2D API, strokes — that is, draws the outlines of — the characters of a text string at the specified coordinates. An optional parameter allows specifying a maximum width for the rendered text, which the `user agent` will achieve by condensing the text or by using a lower font size.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/strokeText)
   */
  strokeText(text: string, x: number, y: number, maxWidth?: number): void;
}
