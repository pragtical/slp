/**
 * Pass an options object to `new PerformanceObserver()`. Pass to `PerformanceObserver.observe()`. Supported fields include `buffered`, `entryTypes` and `type`.
 */
declare class PerformanceObserverInit {

  /**
   * A boolean flag to indicate whether buffered entries should be queued into the observer's buffer. Must be used only with the `type` option.
   */
  buffered: boolean;

  /**
   * An array of strings, each specifying one performance entry type to observe. May not be used together with
   */
  entryTypes: string[];

  /**
   * A single string specifying exactly one performance entry type to observe. May not be used together with the `entryTypes` option.
   */
  type: string;
}
