/**
 * The **`ResizeObserver`** interface reports changes to the dimensions of an Element's content or border box, or the bounding box of an SVGElement.
 */
declare class ResizeObserver {

  /**
   * The **`disconnect()`** method of the ResizeObserver interface unobserves all observed Element or SVGElement targets.
   */
  disconnect(): void;

  /**
   * The **`observe()`** method of the ResizeObserver interface starts observing the specified Element or SVGElement.
   */
  observe(target: Element, options?: ResizeObserverOptions): void;

  /**
   * The **`unobserve()`** method of the ResizeObserver interface ends the observing of a specified Element or SVGElement.
   */
  unobserve(target: Element): void;

  /**
   * Prototype shared by instances of `ResizeObserver`. Use it to inspect the instance API.
   */
  static prototype: ResizeObserver;

  /**
   * Construct an instance with `new ResizeObserver(callback)`.
   *
   * The **`ResizeObserver`** interface reports changes to the dimensions of an Element's content or border box, or the bounding box of an SVGElement.
   */
  constructor(callback: ResizeObserverCallback);
}
