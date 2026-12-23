/**
 * The **`PerformanceEventTiming`** interface of the Event Timing API provides insights into the latency of certain event types triggered by user interaction.
 */
declare class PerformanceEventTiming extends PerformanceEntry {

  /**
   * The read-only **`cancelable`** property returns the associated event's cancelable property, indicating whether the event can be canceled.
   */
  cancelable: boolean;

  /**
   * The read-only **`interactionId`** property of the PerformanceEventTiming interface returns an ID that uniquely identifies a user interaction which triggered a series of associated events.
   */
  interactionId: number;

  /**
   * The read-only **`processingEnd`** property returns the time the last event handler finished executing.
   */
  processingEnd: DOMHighResTimeStamp;

  /**
   * The read-only **`processingStart`** property returns the time at which event dispatch started. This is when event handlers are about to be executed.
   */
  processingStart: DOMHighResTimeStamp;

  /**
   * The read-only **`target`** property returns the associated event's last target which is the node onto which the event was last dispatched.
   */
  target: Node | null;

  /**
   * The **`toJSON()`** method of the PerformanceEventTiming interface is a serializer; it returns a JSON representation of the PerformanceEventTiming object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `PerformanceEventTiming`. Use it to inspect the instance API.
   */
  static prototype: PerformanceEventTiming;

  /**
   * Construct an instance with `new PerformanceEventTiming()`.
   *
   * The **`PerformanceEventTiming`** interface of the Event Timing API provides insights into the latency of certain event types triggered by user interaction.
   */
  constructor();
}
