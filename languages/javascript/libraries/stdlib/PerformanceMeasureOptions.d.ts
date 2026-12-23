/**
 * Options for performance measure. Pass to `Performance.measure()`. Supported fields include `detail`, `duration`, `end` and `start`.
 */
declare class PerformanceMeasureOptions {

  /**
   * Set the initial `detail` value for `PerformanceMeasure`. The read-only `detail` property returns arbitrary metadata that was included in the measure upon construction (when using `performance.measure()`).
   */
  detail: any;

  /**
   * Duration (in milliseconds) between the start and end mark times. If omitted, this defaults to `performance.now()`; the time that has elapsed since the context was created. If provided, you must also specify either `start` or `end` but not both.
   */
  duration: DOMHighResTimeStamp;

  /**
   * Timestamp (`DOMHighResTimeStamp`) to be used as the end time, or string that names a `PerformanceMark` to use for the end time.
   */
  end: string | DOMHighResTimeStamp;

  /**
   * Timestamp (`DOMHighResTimeStamp`) to be used as the start time, or string that names a `PerformanceMark` to use for the start time.
   */
  start: string | DOMHighResTimeStamp;
}
