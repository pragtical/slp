/**
 * **`PerformanceMark`** is an interface for PerformanceEntry objects with an entryType of "mark".
 */
declare class PerformanceMark extends PerformanceEntry {

  /**
   * The read-only **`detail`** property returns arbitrary metadata that was included in the mark upon construction (either when using performance.mark() or the PerformanceMark() constructor).
   */
  detail: any;

  /**
   * Prototype shared by instances of `PerformanceMark`. Use it to inspect the instance API.
   */
  static prototype: PerformanceMark;

  /**
   * Construct an instance with `new PerformanceMark(markName, markOptions)`.
   *
   * **`PerformanceMark`** is an interface for PerformanceEntry objects with an entryType of "mark".
   */
  constructor(markName: string, markOptions?: PerformanceMarkOptions);
}
