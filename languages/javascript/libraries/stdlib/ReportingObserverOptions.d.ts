/**
 * Options for reporting observer. Supported fields include `buffered` and `types`.
 */
declare class ReportingObserverOptions {

  /**
   * A boolean that defines whether the reports that were generated before the observer was able to be created should be observable (`true`) or not (`false`).
   */
  buffered: boolean;

  /**
   * An array of strings representing the types of report to be collected by this observer.
   */
  types: string[];
}
