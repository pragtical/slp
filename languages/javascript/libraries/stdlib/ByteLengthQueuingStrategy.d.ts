/**
 * The **`ByteLengthQueuingStrategy`** interface of the Streams API provides a built-in byte length queuing strategy that can be used when constructing streams.
 */
declare class ByteLengthQueuingStrategy extends QueuingStrategy {

  /**
   * The read-only **`ByteLengthQueuingStrategy.highWaterMark`** property returns the total number of bytes that can be contained in the internal queue before backpressure is applied.
   */
  highWaterMark: number;

  /**
   * The `size()` method of the `ByteLengthQueuingStrategy` interface returns the given chunk's `byteLength` property.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/ByteLengthQueuingStrategy/size)
   */
  size: QueuingStrategySize<ArrayBufferView>;

  /**
   * Prototype shared by instances of `ByteLengthQueuingStrategy`. Use it to inspect the instance API.
   */
  static prototype: ByteLengthQueuingStrategy;

  /**
   * Construct an instance with `new ByteLengthQueuingStrategy(init)`.
   *
   * The **`ByteLengthQueuingStrategy`** interface of the Streams API provides a built-in byte length queuing strategy that can be used when constructing streams.
   */
  constructor(init: QueuingStrategyInit);
}
