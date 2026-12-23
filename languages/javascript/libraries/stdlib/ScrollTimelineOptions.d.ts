/**
 * Options for scroll timeline. Supported fields include `axis` and `source`.
 */
declare class ScrollTimelineOptions {

  /**
   * Set the initial `axis` value for `ScrollTimeline`. The `axis` read-only property of the `ScrollTimeline` interface returns an enumerated value representing the scroll axis that is driving the progress of the timeline.
   */
  axis: ScrollAxis;

  /**
   * A reference to an `Element` representing the scrollable element (_scroller_) whose scroll position will drive the progress of the timeline.
   */
  source: Element | null;
}
