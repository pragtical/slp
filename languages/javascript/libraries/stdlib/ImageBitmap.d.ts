/**
 * The **`ImageBitmap`** interface represents a bitmap image which can be drawn to a <canvas> without undue latency. It can be created from a variety of source objects using the Window.createImageBitmap() or WorkerGlobalScope.createImageBitmap() factory method. ImageBitmap provides an asynchronous and resource efficient pathway to prepare textures for rendering in WebGL.
 */
declare class ImageBitmap {

  /**
   * The **`ImageBitmap.height`** read-only property returns the ImageBitmap object's height in CSS pixels.
   */
  height: number;

  /**
   * The **`ImageBitmap.width`** read-only property returns the ImageBitmap object's width in CSS pixels.
   */
  width: number;

  /**
   * The **`ImageBitmap.close()`** method disposes of all graphical resources associated with an ImageBitmap.
   */
  close(): void;

  /**
   * Prototype shared by instances of `ImageBitmap`. Use it to inspect the instance API.
   */
  static prototype: ImageBitmap;

  /**
   * Construct an instance with `new ImageBitmap()`.
   *
   * The **`ImageBitmap`** interface represents a bitmap image which can be drawn to a <canvas> without undue latency. It can be created from a variety of source objects using the Window.createImageBitmap() or WorkerGlobalScope.createImageBitmap() factory method. ImageBitmap provides an asynchronous and resource efficient pathway to prepare textures for rendering in WebGL.
   */
  constructor();
}
