/**
 * The **`AbortController`** interface represents a controller object that allows you to abort one or more Web requests as and when desired.
 */
declare class AbortController {

  /**
   * The **`signal`** read-only property of the AbortController interface returns an AbortSignal object instance, which can be used to communicate with/abort an asynchronous operation as desired.
   */
  signal: AbortSignal;

  /**
   * The **`abort()`** method of the AbortController interface aborts an asynchronous operation before it has completed. This is able to abort fetch requests, the consumption of any response bodies, or streams.
   */
  abort(reason?: any): void;

  /**
   * Prototype shared by instances of `AbortController`. Use it to inspect the instance API.
   */
  static prototype: AbortController;

  /**
   * Construct an instance with `new AbortController()`.
   *
   * The **`AbortController`** interface represents a controller object that allows you to abort one or more Web requests as and when desired.
   */
  constructor();
}
