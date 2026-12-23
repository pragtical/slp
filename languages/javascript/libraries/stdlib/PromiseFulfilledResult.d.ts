/**
 * Promise fulfilled result interface. Members include `status` and `value`.
 */
declare class PromiseFulfilledResult {

  /**
   * Status reported in `PromiseFulfilledResult`. Read it as `"fulfilled"`.
   */
  status: "fulfilled";

  /**
   * Value reported in `PromiseFulfilledResult`. Read it as `T`.
   */
  value: T;
}
