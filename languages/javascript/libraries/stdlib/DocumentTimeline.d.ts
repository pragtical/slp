/**
 * The **`DocumentTimeline`** interface of the Web Animations API represents animation timelines, including the default document timeline (accessed via Document.timeline).
 */
declare class DocumentTimeline extends AnimationTimeline {

  /**
   * Prototype shared by instances of `DocumentTimeline`. Use it to inspect the instance API.
   */
  static prototype: DocumentTimeline;

  /**
   * Construct an instance with `new DocumentTimeline(options)`.
   *
   * The **`DocumentTimeline`** interface of the Web Animations API represents animation timelines, including the default document timeline (accessed via Document.timeline).
   */
  constructor(options?: DocumentTimelineOptions);
}
