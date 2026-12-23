/**
 * The **`ImageBitmapRenderingContext`** interface is a canvas rendering context that provides the functionality to replace the canvas's contents with the given ImageBitmap. Its context id (the first argument to HTMLCanvasElement.getContext() or OffscreenCanvas.getContext()) is "bitmaprenderer".
 */
declare class ImageBitmapRenderingContext {

  /**
   * The **`ImageBitmapRenderingContext.canvas`** property, part of the Canvas API, is a read-only reference to the HTMLCanvasElement or OffscreenCanvas object that is associated with the given context.
   */
  canvas: HTMLCanvasElement | OffscreenCanvas;

  /**
   * The **`ImageBitmapRenderingContext.transferFromImageBitmap()`** method displays the given ImageBitmap in the canvas associated with this rendering context. The ownership of the ImageBitmap is transferred to the canvas as well.
   */
  transferFromImageBitmap(bitmap: ImageBitmap | null): void;

  /**
   * Prototype shared by instances of `ImageBitmapRenderingContext`. Use it to inspect the instance API.
   */
  static prototype: ImageBitmapRenderingContext;

  /**
   * Construct an instance with `new ImageBitmapRenderingContext()`.
   *
   * The **`ImageBitmapRenderingContext`** interface is a canvas rendering context that provides the functionality to replace the canvas's contents with the given ImageBitmap. Its context id (the first argument to HTMLCanvasElement.getContext() or OffscreenCanvas.getContext()) is "bitmaprenderer".
   */
  constructor();
}
