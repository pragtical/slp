/**
 * The **`PerformanceObserverEntryList`** interface is a list of performance events that were explicitly observed via the observe() method.
 */
declare class PerformanceObserverEntryList {

  /**
   * The **`getEntries()`** method of the PerformanceObserverEntryList interface returns a list of explicitly observed performance entry objects. The list's members are determined by the set of entry types specified in the call to the observe() method. The list is available in the observer's callback function (as the first parameter in the callback).
   */
  getEntries(): PerformanceEntryList;

  /**
   * The **`getEntriesByName()`** method of the PerformanceObserverEntryList interface returns a list of explicitly observed PerformanceEntry objects for a given name and entryType. The list's members are determined by the set of entry types specified in the call to the observe() method. The list is available in the observer's callback function (as the first parameter in the callback).
   */
  getEntriesByName(name: string, type?: string): PerformanceEntryList;

  /**
   * The **`getEntriesByType()`** method of the PerformanceObserverEntryList returns a list of explicitly observed performance entry objects for a given performance entry type. The list's members are determined by the set of entry types specified in the call to the observe() method. The list is available in the observer's callback function (as the first parameter in the callback).
   */
  getEntriesByType(type: string): PerformanceEntryList;

  /**
   * Prototype shared by instances of `PerformanceObserverEntryList`. Use it to inspect the instance API.
   */
  static prototype: PerformanceObserverEntryList;

  /**
   * Construct an instance with `new PerformanceObserverEntryList()`.
   *
   * The **`PerformanceObserverEntryList`** interface is a list of performance events that were explicitly observed via the observe() method.
   */
  constructor();
}
