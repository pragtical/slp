/**
 * Canvas image smoothing interface. Members include `imageSmoothingEnabled` and `imageSmoothingQuality`.
 */
declare class CanvasImageSmoothing {

  /**
   * The `imageSmoothingEnabled` property of the `CanvasRenderingContext2D` interface, part of the Canvas API, determines whether scaled images are smoothed (`true`, default) or not (`false`). On getting the `imageSmoothingEnabled` property, the last value it was set to is returned.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/imageSmoothingEnabled)
   */
  imageSmoothingEnabled: boolean;

  /**
   * The `imageSmoothingQuality` property of the `CanvasRenderingContext2D` interface, part of the Canvas API, lets you set the quality of image smoothing.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CanvasRenderingContext2D/imageSmoothingQuality)
   */
  imageSmoothingQuality: ImageSmoothingQuality;
}
