/**
 * The **`ScrollTimeline`** interface of the Web Animations API represents a scroll progress timeline (see CSS scroll-driven animations for more details).
 */
declare class ScrollTimeline extends AnimationTimeline {

  /**
   * The **`axis`** read-only property of the ScrollTimeline interface returns an enumerated value representing the scroll axis that is driving the progress of the timeline.
   */
  axis: ScrollAxis;

  /**
   * The **`source`** read-only property of the ScrollTimeline interface returns a reference to the scrollable element (scroller) whose scroll position is driving the progress of the timeline and therefore the animation.
   */
  source: Element | null;

  /**
   * Prototype shared by instances of `ScrollTimeline`. Use it to inspect the instance API.
   */
  static prototype: ScrollTimeline;

  /**
   * Construct an instance with `new ScrollTimeline(options)`.
   *
   * The **`ScrollTimeline`** interface of the Web Animations API represents a scroll progress timeline (see CSS scroll-driven animations for more details).
   */
  constructor(options?: ScrollTimelineOptions);
}
