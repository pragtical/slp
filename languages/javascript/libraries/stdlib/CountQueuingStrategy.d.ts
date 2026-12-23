/**
 * The **`CountQueuingStrategy`** interface of the Streams API provides a built-in chunk counting queuing strategy that can be used when constructing streams.
 */
declare class CountQueuingStrategy extends QueuingStrategy {

  /**
   * The read-only **`CountQueuingStrategy.highWaterMark`** property returns the total number of chunks that can be contained in the internal queue before backpressure is applied.
   */
  highWaterMark: number;

  /**
   * The `size()` method of the `CountQueuingStrategy` interface always returns `1`, so that the total queue size is a count of the number of chunks in the queue.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CountQueuingStrategy/size)
   */
  size: QueuingStrategySize;

  /**
   * Prototype shared by instances of `CountQueuingStrategy`. Use it to inspect the instance API.
   */
  static prototype: CountQueuingStrategy;

  /**
   * Construct an instance with `new CountQueuingStrategy(init)`.
   *
   * The **`CountQueuingStrategy`** interface of the Streams API provides a built-in chunk counting queuing strategy that can be used when constructing streams.
   */
  constructor(init: QueuingStrategyInit);
}
