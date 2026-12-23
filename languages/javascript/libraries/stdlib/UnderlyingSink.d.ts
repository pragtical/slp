/**
 * Underlying sink interface. Members include `abort`, `close`, `start` and `type`.
 */
declare class UnderlyingSink {

  /**
   * Optional abort for `UnderlyingSink`. Supply the field as `abort: UnderlyingSinkAbortCallback`.
   */
  abort: UnderlyingSinkAbortCallback;

  /**
   * Optional close for `UnderlyingSink`. Supply the field as `close: UnderlyingSinkCloseCallback`.
   */
  close: UnderlyingSinkCloseCallback;

  /**
   * Optional start for `UnderlyingSink`. Supply the field as `start: UnderlyingSinkStartCallback`.
   */
  start: UnderlyingSinkStartCallback;

  /**
   * Optional type for `UnderlyingSink`. Supply the field as `type: undefined`.
   */
  type: undefined;

  /**
   * Optional write for `UnderlyingSink`. Supply the field as `write: UnderlyingSinkWriteCallback<W>`.
   */
  write: UnderlyingSinkWriteCallback<W>;
}
