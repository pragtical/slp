/**
 * Paint timing mixin interface. Members include `paintTime` and `presentationTime`.
 */
declare class PaintTimingMixin {

  /**
   * Required paint time for `PaintTimingMixin`. Supply the field as `paintTime: DOMHighResTimeStamp`.
   */
  paintTime: DOMHighResTimeStamp;

  /**
   * A `DOMHighResTimeStamp` representing the time when the browser submitted the frame for composition.
   */
  presentationTime: DOMHighResTimeStamp | null;
}
