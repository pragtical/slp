/**
 * Iterator yield result interface. Members include `done` and `value`.
 */
declare class IteratorYieldResult {

  /**
   * Done reported in `IteratorYieldResult`. Check whether the value is available before using it.
   */
  done: false;

  /**
   * Value reported in `IteratorYieldResult`. Read it as `TYield`.
   */
  value: TYield;
}
