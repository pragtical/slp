/**
 * Readable stream read value result interface. Members include `done` and `value`.
 */
declare class ReadableStreamReadValueResult {

  /**
   * Done reported in `ReadableStreamReadValueResult`. Read it as `false`.
   */
  done: false;

  /**
   * Value reported in `ReadableStreamReadValueResult`. Read it as `T`.
   */
  value: T;
}
