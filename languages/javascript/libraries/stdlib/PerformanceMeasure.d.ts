/**
 * **`PerformanceMeasure`** is an abstract interface for PerformanceEntry objects with an entryType of "measure". Entries of this type are created by calling performance.measure() to add a named DOMHighResTimeStamp (the measure) between two marks to the browser's performance timeline.
 */
declare class PerformanceMeasure extends PerformanceEntry {

  /**
   * The read-only **`detail`** property returns arbitrary metadata that was included in the mark upon construction (when using performance.measure().
   */
  detail: any;

  /**
   * Prototype shared by instances of `PerformanceMeasure`. Use it to inspect the instance API.
   */
  static prototype: PerformanceMeasure;

  /**
   * Construct an instance with `new PerformanceMeasure()`.
   *
   * **`PerformanceMeasure`** is an abstract interface for PerformanceEntry objects with an entryType of "measure". Entries of this type are created by calling performance.measure() to add a named DOMHighResTimeStamp (the measure) between two marks to the browser's performance timeline.
   */
  constructor();
}
