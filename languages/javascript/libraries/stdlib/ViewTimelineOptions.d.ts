/**
 * Options for view timeline. Supported fields include `axis`, `inset` and `subject`.
 */
declare class ViewTimelineOptions {

  /**
   * Optional axis for `ViewTimelineOptions`. Supply the field as `axis: ScrollAxis`.
   */
  axis: ScrollAxis;

  /**
   * Optional inset for `ViewTimelineOptions`. Supply the field as `inset: string | (CSSNumericValue | CSSKeywordValue)[]`.
   */
  inset: string | (CSSNumericValue | CSSKeywordValue)[];

  /**
   * A reference to an `Element` representing the subject element whose visibility within its nearest ancestor scrollable element (scroller) will drive the progress of the timeline.
   */
  subject: Element;
}
