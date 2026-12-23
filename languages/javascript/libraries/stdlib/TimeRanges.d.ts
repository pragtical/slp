/**
 * When loading a media resource for use by an <audio> or <video> element, the **`TimeRanges`** interface is used for representing the time ranges of the media resource that have been buffered, the time ranges that have been played, and the time ranges that are seekable.
 */
declare class TimeRanges {

  /**
   * The **`TimeRanges.length`** read-only property returns the number of ranges in the object.
   */
  length: number;

  /**
   * The **`end()`** method of the TimeRanges interface returns the time offset (in seconds) at which a specified time range ends.
   */
  end(index: number): number;

  /**
   * The **`start()`** method of the TimeRanges interface returns the time offset (in seconds) at which a specified time range begins.
   */
  start(index: number): number;

  /**
   * Prototype shared by instances of `TimeRanges`. Use it to inspect the instance API.
   */
  static prototype: TimeRanges;

  /**
   * Construct an instance with `new TimeRanges()`.
   *
   * When loading a media resource for use by an <audio> or <video> element, the **`TimeRanges`** interface is used for representing the time ranges of the media resource that have been buffered, the time ranges that have been played, and the time ranges that are seekable.
   */
  constructor();
}
