/**
 * The **`ReportingObserver`** interface of the Reporting API allows you to collect and access reports.
 */
declare class ReportingObserver {

  /**
   * The **`disconnect()`** method of the ReportingObserver interface stops a reporting observer that had previously started observing from collecting reports.
   */
  disconnect(): void;

  /**
   * The **`observe()`** method of the ReportingObserver interface instructs a reporting observer to start collecting reports in its report queue.
   */
  observe(): void;

  /**
   * The **`takeRecords()`** method of the ReportingObserver interface returns the current list of reports contained in the observer's report queue, and empties the queue.
   */
  takeRecords(): ReportList;

  /**
   * Prototype shared by instances of `ReportingObserver`. Use it to inspect the instance API.
   */
  static prototype: ReportingObserver;

  /**
   * Construct an instance with `new ReportingObserver(callback, options)`.
   *
   * The **`ReportingObserver`** interface of the Reporting API allows you to collect and access reports.
   */
  constructor(callback: ReportingObserverCallback, options?: ReportingObserverOptions);
}
