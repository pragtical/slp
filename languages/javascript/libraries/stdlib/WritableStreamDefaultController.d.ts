/**
 * The **`WritableStreamDefaultController`** interface of the Streams API represents a controller allowing control of a WritableStream's state. When constructing a WritableStream, the underlying sink is given a corresponding WritableStreamDefaultController instance to manipulate.
 */
declare class WritableStreamDefaultController {

  /**
   * The read-only **`signal`** property of the WritableStreamDefaultController interface returns the AbortSignal associated with the controller.
   */
  signal: AbortSignal;

  /**
   * The **`error()`** method of the WritableStreamDefaultController interface causes any future interactions with the associated stream to error.
   */
  error(e?: any): void;

  /**
   * Prototype shared by instances of `WritableStreamDefaultController`. Use it to inspect the instance API.
   */
  static prototype: WritableStreamDefaultController;

  /**
   * Construct an instance with `new WritableStreamDefaultController()`.
   *
   * The **`WritableStreamDefaultController`** interface of the Streams API represents a controller allowing control of a WritableStream's state. When constructing a WritableStream, the underlying sink is given a corresponding WritableStreamDefaultController instance to manipulate.
   */
  constructor();
}
