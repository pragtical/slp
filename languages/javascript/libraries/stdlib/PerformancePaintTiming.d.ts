/**
 * The **`PerformancePaintTiming`** interface provides timing information about "paint" (also called "render") operations during web page construction. "Paint" refers to conversion of the render tree to on-screen pixels.
 */
declare class PerformancePaintTiming extends PerformanceEntry,PaintTimingMixin {

  /**
   * The **`toJSON()`** method of the PerformancePaintTiming interface is a serializer; it returns a JSON representation of the PerformancePaintTiming object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `PerformancePaintTiming`. Use it to inspect the instance API.
   */
  static prototype: PerformancePaintTiming;

  /**
   * Construct an instance with `new PerformancePaintTiming()`.
   *
   * The **`PerformancePaintTiming`** interface provides timing information about "paint" (also called "render") operations during web page construction. "Paint" refers to conversion of the render tree to on-screen pixels.
   */
  constructor();
}
