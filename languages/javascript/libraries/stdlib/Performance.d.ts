/**
 * The **`Performance`** interface provides access to performance-related information for the current page.
 */
declare class Performance extends EventTarget {

  /**
   * The read-only **`performance.eventCounts`** property is an EventCounts map containing the number of events which have been dispatched per event type since the page was loaded.
   */
  eventCounts: EventCounts;

  /**
   * The read-only **`performance.interactionCount`** property represents the number of real-user interactions that have occurred on the page since it was loaded.
   */
  interactionCount: number;

  /**
   * The legacy **`Performance.navigation`** read-only property returns a PerformanceNavigation object representing the type of navigation that occurs in the given browsing context, such as the number of redirections needed to fetch the resource.
   */
  navigation: PerformanceNavigation;

  /**
   * Assign a callback for the `resourcetimingbufferfull` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Performance/resourcetimingbufferfull_event)
   */
  onresourcetimingbufferfull: ((this: Performance, ev: Event) => any) | null;

  /**
   * The **`timeOrigin`** read-only property of the Performance interface returns the high resolution timestamp that is used as the baseline for performance-related timestamps.
   */
  timeOrigin: DOMHighResTimeStamp;

  /**
   * The legacy **`Performance.timing`** read-only property returns a PerformanceTiming object containing latency-related performance information.
   */
  timing: PerformanceTiming;

  /**
   * The **`clearMarks()`** method removes all or specific PerformanceMark objects from the browser's performance timeline.
   */
  clearMarks(markName?: string): void;

  /**
   * The **`clearMeasures()`** method removes all or specific PerformanceMeasure objects from the browser's performance timeline.
   */
  clearMeasures(measureName?: string): void;

  /**
   * The **`clearResourceTimings()`** method removes all performance entries with an entryType of "resource" from the browser's performance timeline and sets the size of the performance resource data buffer to zero.
   */
  clearResourceTimings(): void;

  /**
   * The **`getEntries()`** method returns an array of all PerformanceEntry objects currently present in the performance timeline.
   */
  getEntries(): PerformanceEntryList;

  /**
   * The **`getEntriesByName()`** method returns an array of PerformanceEntry objects currently present in the performance timeline with the given name and type.
   */
  getEntriesByName(name: string, type?: string): PerformanceEntryList;

  /**
   * The **`getEntriesByType()`** method returns an array of PerformanceEntry objects currently present in the performance timeline for a given type.
   */
  getEntriesByType(type: string): PerformanceEntryList;

  /**
   * The **`mark()`** method creates a named PerformanceMark object representing a high resolution timestamp marker in the browser's performance timeline.
   */
  mark(markName: string, markOptions?: PerformanceMarkOptions): PerformanceMark;

  /**
   * The **`measure()`** method creates a named PerformanceMeasure object representing a time measurement between two marks in the browser's performance timeline.
   */
  measure(measureName: string, startOrMeasureOptions?: string | PerformanceMeasureOptions, endMark?: string): PerformanceMeasure;

  /**
   * The **`performance.now()`** method returns a high resolution timestamp in milliseconds. It represents the time elapsed since Performance.timeOrigin (the time when navigation has started in window contexts, or the time when the worker is run in Worker and ServiceWorker contexts).
   */
  now(): DOMHighResTimeStamp;

  /**
   * The **`setResourceTimingBufferSize()`** method sets the desired size of the browser's resource timing buffer which stores the "resource" performance entries.
   */
  setResourceTimingBufferSize(maxSize: number): void;

  /**
   * The **`toJSON()`** method of the Performance interface is a serializer; it returns a JSON representation of the Performance object.
   */
  toJSON(): any;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Performance, ev: PerformanceEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Performance, ev: PerformanceEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Performance`. Use it to inspect the instance API.
   */
  static prototype: Performance;

  /**
   * Construct an instance with `new Performance()`.
   *
   * The **`Performance`** interface provides access to performance-related information for the current page.
   */
  constructor();
}
