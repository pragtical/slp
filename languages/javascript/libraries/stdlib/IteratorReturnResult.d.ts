/**
 * Iterator return result interface. Members include `done` and `value`.
 */
declare class IteratorReturnResult {

  /**
   * Done reported in `IteratorReturnResult`. Read it as `true`.
   */
  done: true;

  /**
   * Value reported in `IteratorReturnResult`. Read it as `TReturn`.
   */
  value: TReturn;
}
