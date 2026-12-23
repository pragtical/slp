/**
 * The **`PerformanceServerTiming`** interface surfaces server metrics that are sent with the response in the Server-Timing HTTP header.
 */
declare class PerformanceServerTiming {

  /**
   * The **`description`** read-only property returns a string value of the server-specified metric description, or an empty string.
   */
  description: string;

  /**
   * The **`duration`** read-only property returns a double that contains the server-specified metric duration (usually in milliseconds), or the value 0.0.
   */
  duration: DOMHighResTimeStamp;

  /**
   * The **`name`** read-only property returns a string value of the server-specified metric name.
   */
  name: string;

  /**
   * The **`toJSON()`** method of the PerformanceServerTiming interface is a serializer; it returns a JSON representation of the PerformanceServerTiming object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `PerformanceServerTiming`. Use it to inspect the instance API.
   */
  static prototype: PerformanceServerTiming;

  /**
   * Construct an instance with `new PerformanceServerTiming()`.
   *
   * The **`PerformanceServerTiming`** interface surfaces server metrics that are sent with the response in the Server-Timing HTTP header.
   */
  constructor();
}
