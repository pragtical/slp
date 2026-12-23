/**
 * The **`PerformanceObserver`** interface is used to observe performance measurement events and be notified of new performance entries as they are recorded in the browser's performance timeline.
 */
declare class PerformanceObserver {

  /**
   * The **`disconnect()`** method of the PerformanceObserver interface is used to stop the performance observer from receiving any performance entry events.
   */
  disconnect(): void;

  /**
   * The **`observe()`** method of the PerformanceObserver interface is used to specify the set of performance entry types to observe.
   */
  observe(options?: PerformanceObserverInit): void;

  /**
   * The **`takeRecords()`** method of the PerformanceObserver interface returns the current list of PerformanceEntry objects stored in the performance observer, emptying it out.
   */
  takeRecords(): PerformanceEntryList;

  /**
   * Prototype shared by instances of `PerformanceObserver`. Use it to inspect the instance API.
   */
  static prototype: PerformanceObserver;

  /**
   * Construct an instance with `new PerformanceObserver(callback)`.
   *
   * The **`PerformanceObserver`** interface is used to observe performance measurement events and be notified of new performance entries as they are recorded in the browser's performance timeline.
   */
  constructor(callback: PerformanceObserverCallback);

  /**
   * The static **`supportedEntryTypes`** read-only property of the PerformanceObserver interface returns an array of the entryType values supported by the user agent.
   */
  static supportedEntryTypes: ReadonlyArray<string>;
}
