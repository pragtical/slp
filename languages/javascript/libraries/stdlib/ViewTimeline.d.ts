/**
 * The **`ViewTimeline`** interface of the Web Animations API represents a view progress timeline (see CSS scroll-driven animations for more details).
 */
declare class ViewTimeline extends ScrollTimeline {

  /**
   * The **`endOffset`** read-only property of the ViewTimeline interface returns a CSSNumericValue representing the ending (100% progress) scroll position of the timeline as an offset from the start of the overflowing section of content in the scroller.
   */
  endOffset: CSSNumericValue;

  /**
   * The **`startOffset`** read-only property of the ViewTimeline interface returns a CSSNumericValue representing the starting (0% progress) scroll position of the timeline as an offset from the start of the overflowing section of content in the scroller.
   */
  startOffset: CSSNumericValue;

  /**
   * The **`subject`** read-only property of the ViewTimeline interface returns a reference to the subject element whose visibility within its nearest ancestor scrollable element (scroller) is driving the progress of the timeline.
   */
  subject: Element;

  /**
   * Prototype shared by instances of `ViewTimeline`. Use it to inspect the instance API.
   */
  static prototype: ViewTimeline;

  /**
   * Construct an instance with `new ViewTimeline(options)`.
   *
   * The **`ViewTimeline`** interface of the Web Animations API represents a view progress timeline (see CSS scroll-driven animations for more details).
   */
  constructor(options?: ViewTimelineOptions);
}
