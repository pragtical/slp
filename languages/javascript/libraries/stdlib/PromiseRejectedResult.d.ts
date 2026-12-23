/**
 * Promise rejected result interface. Members include `status` and `reason`.
 */
declare class PromiseRejectedResult {

  /**
   * Status reported in `PromiseRejectedResult`. Read it as `"rejected"`.
   */
  status: "rejected";

  /**
   * Any value or `Object` which represents the reason the promise was
   */
  reason: any;
}
