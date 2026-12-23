/**
 * The **`EventCounts`** interface of the Performance API provides the number of events that have been dispatched for each event type.
 */
declare class EventCounts extends ReadonlyMap {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: number, key: string, parent: EventCounts) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `EventCounts`. Use it to inspect the instance API.
   */
  static prototype: EventCounts;

  /**
   * Construct an instance with `new EventCounts()`.
   *
   * The **`EventCounts`** interface of the Performance API provides the number of events that have been dispatched for each event type.
   */
  constructor();
}
