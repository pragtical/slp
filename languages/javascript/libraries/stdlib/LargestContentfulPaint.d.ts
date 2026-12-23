/**
 * The **`LargestContentfulPaint`** interface provides timing information about the largest image or text paint before user input on a web page.
 */
declare class LargestContentfulPaint extends PerformanceEntry,PaintTimingMixin {

  /**
   * The **`element`** read-only property of the LargestContentfulPaint interface returns an object representing the Element that is the largest contentful paint.
   */
  element: Element | null;

  /**
   * The **`id`** read-only property of the LargestContentfulPaint interface returns the ID of the element that is the largest contentful paint.
   */
  id: string;

  /**
   * The **`loadTime`** read-only property of the LargestContentfulPaint interface returns the time that the element was loaded.
   */
  loadTime: DOMHighResTimeStamp;

  /**
   * The **`renderTime`** read-only property of the LargestContentfulPaint interface represents the time that the element was rendered to the screen.
   */
  renderTime: DOMHighResTimeStamp;

  /**
   * The **`size`** read-only property of the LargestContentfulPaint interface returns the intrinsic size of the element that is the largest contentful paint.
   */
  size: number;

  /**
   * The **`url`** read-only property of the LargestContentfulPaint interface returns the request URL of the element, if the element is an image.
   */
  url: string;

  /**
   * The **`toJSON()`** method of the LargestContentfulPaint interface is a serializer; it returns a JSON representation of the LargestContentfulPaint object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `LargestContentfulPaint`. Use it to inspect the instance API.
   */
  static prototype: LargestContentfulPaint;

  /**
   * Construct an instance with `new LargestContentfulPaint()`.
   *
   * The **`LargestContentfulPaint`** interface provides timing information about the largest image or text paint before user input on a web page.
   */
  constructor();
}
