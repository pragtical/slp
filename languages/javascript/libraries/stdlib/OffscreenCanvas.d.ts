/**
 * When using the <canvas> element or the Canvas API, rendering, animation, and user interaction usually happen on the main execution thread of a web application. The computation relating to canvas animations and rendering can have a significant impact on application performance.
 */
declare class OffscreenCanvas extends EventTarget {

  /**
   * The **`height`** property returns and sets the height of an OffscreenCanvas object.
   */
  height: number;

  /**
   * Assign a callback for the `contextlost` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/OffscreenCanvas/contextlost_event)
   */
  oncontextlost: ((this: OffscreenCanvas, ev: Event) => any) | null;

  /**
   * Assign a callback for the `contextrestored` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/OffscreenCanvas/contextrestored_event)
   */
  oncontextrestored: ((this: OffscreenCanvas, ev: Event) => any) | null;

  /**
   * The **`width`** property returns and sets the width of an OffscreenCanvas object.
   */
  width: number;

  /**
   * The **`OffscreenCanvas.convertToBlob()`** method creates a Blob object representing the image contained in the canvas.
   */
  convertToBlob(options?: ImageEncodeOptions): Promise<Blob>;

  /**
   * The **`OffscreenCanvas.getContext()`** method returns a drawing context for an offscreen canvas, or null if the context identifier is not supported, or the offscreen canvas has already been set to a different context mode.
   */
  getContext(contextId: "2d", options?: any): OffscreenCanvasRenderingContext2D | null;

  /**
   * The `OffscreenCanvas.getContext()` method returns a drawing context for an offscreen canvas, or `null` if the context identifier is not supported, or the offscreen canvas has already been set to a different context mode.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/OffscreenCanvas/getContext)
   */
  getContext(contextId: "bitmaprenderer", options?: any): ImageBitmapRenderingContext | null;

  /**
   * The `OffscreenCanvas.getContext()` method returns a drawing context for an offscreen canvas, or `null` if the context identifier is not supported, or the offscreen canvas has already been set to a different context mode.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/OffscreenCanvas/getContext)
   */
  getContext(contextId: "webgl", options?: any): WebGLRenderingContext | null;

  /**
   * The `OffscreenCanvas.getContext()` method returns a drawing context for an offscreen canvas, or `null` if the context identifier is not supported, or the offscreen canvas has already been set to a different context mode.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/OffscreenCanvas/getContext)
   */
  getContext(contextId: "webgl2", options?: any): WebGL2RenderingContext | null;

  /**
   * The `OffscreenCanvas.getContext()` method returns a drawing context for an offscreen canvas, or `null` if the context identifier is not supported, or the offscreen canvas has already been set to a different context mode.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/OffscreenCanvas/getContext)
   */
  getContext(contextId: OffscreenRenderingContextId, options?: any): OffscreenRenderingContext | null;

  /**
   * The **`OffscreenCanvas.transferToImageBitmap()`** method creates an ImageBitmap object from the most recently rendered image of the OffscreenCanvas. The OffscreenCanvas allocates a new image for its subsequent rendering.
   */
  transferToImageBitmap(): ImageBitmap;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: OffscreenCanvas, ev: OffscreenCanvasEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: OffscreenCanvas, ev: OffscreenCanvasEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `OffscreenCanvas`. Use it to inspect the instance API.
   */
  static prototype: OffscreenCanvas;

  /**
   * Construct an instance with `new OffscreenCanvas(width, height)`.
   *
   * When using the <canvas> element or the Canvas API, rendering, animation, and user interaction usually happen on the main execution thread of a web application. The computation relating to canvas animations and rendering can have a significant impact on application performance.
   */
  constructor(width: number, height: number);
}
