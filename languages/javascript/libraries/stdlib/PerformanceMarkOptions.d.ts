/**
 * Options for performance mark. Pass to `Performance.mark()`. Supported fields include `detail` and `startTime`.
 */
declare class PerformanceMarkOptions {

  /**
   * Arbitrary metadata to include in the mark. Defaults to `null`.
   */
  detail: any;

  /**
   * `DOMHighResTimeStamp` to use as the mark time. Defaults to `performance.now()`.
   */
  startTime: DOMHighResTimeStamp;
}
