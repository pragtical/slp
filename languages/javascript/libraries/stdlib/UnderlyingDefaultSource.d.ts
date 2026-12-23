/**
 * Underlying default source interface. Members include `cancel`, `pull`, `start` and `type`.
 */
declare class UnderlyingDefaultSource {

  /**
   * Optional cancel for `UnderlyingDefaultSource`. Supply the field as `cancel: UnderlyingSourceCancelCallback`.
   */
  cancel: UnderlyingSourceCancelCallback;

  /**
   * Optional pull for `UnderlyingDefaultSource`. Supply the field as `pull: (controller: ReadableStreamDefaultController<R>) => void | PromiseLike<void>`.
   */
  pull: (controller: ReadableStreamDefaultController<R>) => void | PromiseLike<void>;

  /**
   * Optional start for `UnderlyingDefaultSource`. Supply the field as `start: (controller: ReadableStreamDefaultController<R>) => any`.
   */
  start: (controller: ReadableStreamDefaultController<R>) => any;

  /**
   * Optional type for `UnderlyingDefaultSource`. Supply the field as `type: undefined`.
   */
  type: undefined;
}
