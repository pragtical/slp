/**
 * The **`PerformanceNavigationTiming`** interface provides methods and properties to store and retrieve metrics regarding the browser's document navigation events. For example, this interface can be used to determine how much time it takes to load or unload a document.
 */
declare class PerformanceNavigationTiming extends PerformanceResourceTiming {

  /**
   * The **`domComplete`** read-only property returns a DOMHighResTimeStamp representing the time immediately before the user agent sets the document's readyState to "complete".
   */
  domComplete: DOMHighResTimeStamp;

  /**
   * The **`domContentLoadedEventEnd`** read-only property returns a DOMHighResTimeStamp representing the time immediately after the current document's DOMContentLoaded event handler completes.
   */
  domContentLoadedEventEnd: DOMHighResTimeStamp;

  /**
   * The **`domContentLoadedEventStart`** read-only property returns a DOMHighResTimeStamp representing the time immediately before the current document's DOMContentLoaded event handler starts.
   */
  domContentLoadedEventStart: DOMHighResTimeStamp;

  /**
   * The **`domInteractive`** read-only property returns a DOMHighResTimeStamp representing the time immediately before the user agent sets the document's readyState to "interactive".
   */
  domInteractive: DOMHighResTimeStamp;

  /**
   * The **`loadEventEnd`** read-only property returns a DOMHighResTimeStamp representing the time immediately after the current document's load event handler completes.
   */
  loadEventEnd: DOMHighResTimeStamp;

  /**
   * The **`loadEventStart`** read-only property returns a DOMHighResTimeStamp representing the time immediately before the current document's load event handler starts.
   */
  loadEventStart: DOMHighResTimeStamp;

  /**
   * The **`redirectCount`** read-only property returns a number representing the number of redirects since the last non-redirect navigation in the current browsing context.
   */
  redirectCount: number;

  /**
   * The **`type`** read-only property returns the type of navigation.
   */
  type: NavigationTimingType;

  /**
   * The **`unloadEventEnd`** read-only property returns a DOMHighResTimeStamp representing the time immediately after the previous document's unload event handler completes.
   */
  unloadEventEnd: DOMHighResTimeStamp;

  /**
   * The **`unloadEventStart`** read-only property returns a DOMHighResTimeStamp representing the time immediately before the previous document's unload event handler starts.
   */
  unloadEventStart: DOMHighResTimeStamp;

  /**
   * The **`toJSON()`** method of the PerformanceNavigationTiming interface is a serializer; it returns a JSON representation of the PerformanceNavigationTiming object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `PerformanceNavigationTiming`. Use it to inspect the instance API.
   */
  static prototype: PerformanceNavigationTiming;

  /**
   * Construct an instance with `new PerformanceNavigationTiming()`.
   *
   * The **`PerformanceNavigationTiming`** interface provides methods and properties to store and retrieve metrics regarding the browser's document navigation events. For example, this interface can be used to determine how much time it takes to load or unload a document.
   */
  constructor();
}
