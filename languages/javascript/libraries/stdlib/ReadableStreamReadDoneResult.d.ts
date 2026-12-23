/**
 * Readable stream read done result interface. Members include `done` and `value`.
 */
declare class ReadableStreamReadDoneResult {

  /**
   * Done reported in `ReadableStreamReadDoneResult`. Read it as `true`.
   */
  done: true;

  /**
   * Value reported in `ReadableStreamReadDoneResult`. Read it as `T | undefined`.
   */
  value: T | undefined;
}
