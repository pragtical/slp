/**
 * Transformer interface. Members include `flush`, `readableType`, `start` and `transform`.
 */
declare class Transformer {

  /**
   * Optional flush for `Transformer`. Supply the field as `flush: TransformerFlushCallback<O>`.
   */
  flush: TransformerFlushCallback<O>;

  /**
   * Optional readable type for `Transformer`. Supply the field as `readableType: undefined`.
   */
  readableType: undefined;

  /**
   * Optional start for `Transformer`. Supply the field as `start: TransformerStartCallback<O>`.
   */
  start: TransformerStartCallback<O>;

  /**
   * Optional transform for `Transformer`. Supply the field as `transform: TransformerTransformCallback<I, O>`.
   */
  transform: TransformerTransformCallback<I, O>;

  /**
   * Optional writable type for `Transformer`. Supply the field as `writableType: undefined`.
   */
  writableType: undefined;
}
