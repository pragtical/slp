/**
 * Canvas image data interface. Members include `createImageData`, `getImageData` and `putImageData`.
 */
declare class CanvasImageData {

  /**
   * The `CanvasRenderingContext2D.createImageData()` method of the Canvas 2D API creates a new, blank `ImageData` object with the specified dimensions. All of the pixels in the new object are transparent black.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/createImageData)
   */
  createImageData(sw: number, sh: number, settings?: ImageDataSettings): ImageData;

  /**
   * The `CanvasRenderingContext2D.createImageData()` method of the Canvas 2D API creates a new, blank `ImageData` object with the specified dimensions. All of the pixels in the new object are transparent black. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/createImageData)
   */
  createImageData(imageData: ImageData): ImageData;

  /**
   * The `CanvasRenderingContext2D` method `getImageData()` of the Canvas 2D API returns an `ImageData` object representing the underlying pixel data for a specified portion of the canvas.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/getImageData)
   */
  getImageData(sx: number, sy: number, sw: number, sh: number, settings?: ImageDataSettings): ImageData;

  /**
   * The `CanvasRenderingContext2D.putImageData()` method of the Canvas 2D API paints data from the given `ImageData` object onto the canvas. If a dirty rectangle is provided, only the pixels from that rectangle are painted. This method is not affected by the canvas transformation matrix.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/putImageData)
   */
  putImageData(imageData: ImageData, dx: number, dy: number): void;

  /**
   * The `CanvasRenderingContext2D.putImageData()` method of the Canvas 2D API paints data from the given `ImageData` object onto the canvas. If a dirty rectangle is provided, only the pixels from that rectangle are painted. This method is not affected by the canvas transformation matrix. [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/putImageData)
   */
  putImageData(imageData: ImageData, dx: number, dy: number, dirtyX: number, dirtyY: number, dirtyWidth: number, dirtyHeight: number): void;
}
