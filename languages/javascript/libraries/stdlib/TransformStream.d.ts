/**
 * The **`TransformStream`** interface of the Streams API represents a concrete implementation of the pipe chain transform stream concept.
 */
declare class TransformStream {

  /**
   * The **`readable`** read-only property of the TransformStream interface returns the ReadableStream instance controlled by this TransformStream. This stream emits the transformed output data.
   */
  readable: ReadableStream<O>;

  /**
   * The **`writable`** read-only property of the TransformStream interface returns the WritableStream instance controlled by this TransformStream. This stream accepts input data that will be transformed and emitted to the readable stream.
   */
  writable: WritableStream<I>;

  /**
   * Prototype shared by instances of `TransformStream`. Use it to inspect the instance API.
   */
  static prototype: TransformStream;

  /**
   * Construct an instance with `new TransformStream(transformer, writableStrategy, readableStrategy)`.
   *
   * The **`TransformStream`** interface of the Streams API represents a concrete implementation of the pipe chain transform stream concept.
   */
  constructor(transformer?: Transformer<I, O>, writableStrategy?: QueuingStrategy<I>, readableStrategy?: QueuingStrategy<O>);
}
