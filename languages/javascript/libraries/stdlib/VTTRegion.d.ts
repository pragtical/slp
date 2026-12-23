/**
 * The **`VTTRegion`** interface of the WebVTT API describes a portion of the video to render a VTTCue onto.
 */
declare class VTTRegion {

  /**
   * The `id` property of the `VTTRegion` interface is a string that identifies the region.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/id)
   */
  id: string;

  /**
   * The `lines` property of the `VTTRegion` interface represents the height of the region, in number of lines.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/lines)
   */
  lines: number;

  /**
   * The `regionAnchorX` property of the `VTTRegion` interface represents the x-coordinate of the region anchor, as a percentage of the region's width.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/regionAnchorX)
   */
  regionAnchorX: number;

  /**
   * The `regionAnchorY` property of the `VTTRegion` interface represents the y-coordinate of the region anchor, as a percentage of the region's height.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/regionAnchorY)
   */
  regionAnchorY: number;

  /**
   * The `scroll` property of the `VTTRegion` interface is an enumerated value indicating how existing cues in the region move when a new cue is added.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/scroll)
   */
  scroll: ScrollSetting;

  /**
   * The `viewportAnchorX` property of the `VTTRegion` interface represents the x-coordinate of the viewport anchor, as a percentage of the video's width.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/viewportAnchorX)
   */
  viewportAnchorX: number;

  /**
   * The `viewportAnchorY` property of the `VTTRegion` interface represents the y-coordinate of the viewport anchor, as a percentage of the video's height.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/viewportAnchorY)
   */
  viewportAnchorY: number;

  /**
   * The `width` property of the `VTTRegion` interface represents the width of the region, as a percentage of the video's width.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/VTTRegion/width)
   */
  width: number;

  /**
   * Prototype shared by instances of `VTTRegion`. Use it to inspect the instance API.
   */
  static prototype: VTTRegion;

  /**
   * Construct an instance with `new VTTRegion()`.
   *
   * The **`VTTRegion`** interface of the WebVTT API describes a portion of the video to render a VTTCue onto.
   */
  constructor();
}
