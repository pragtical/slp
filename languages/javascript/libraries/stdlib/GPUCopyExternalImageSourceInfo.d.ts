/**
 * GPU copy external image source info interface. Pass to `GPUQueue.copyExternalImageToTexture()`.
 */
declare class GPUCopyExternalImageSourceInfo {

  /**
   * A boolean. If set to `true`, the image capture is flipped vertically. If omitted, `flipY` defaults to `false`.
   */
  flipY: boolean;

  /**
   * An object or array specifying the origin of the copy — the minimum corner of the texture region to write the image data to. Together with `copySize`, this defines the full extent of the region to copy to. The `x`, `y`, and `z` values default to 0 if any of all of `origin` is omitted.
   */
  origin: GPUOrigin2D;

  /**
   * An object providing the source of the snapshot to copy. This can be an `HTMLCanvasElement`, `HTMLImageElement`, `HTMLVideoElement`, `ImageBitmap`, `ImageData`, `OffscreenCanvas`, or `VideoFrame` object. The image source data is captured at the exact moment `copyExternalImageToTexture()` is invoked.
   */
  source: GPUCopyExternalImageSource;
}
