/**
 * Lock info interface. Members include `clientId`, `mode` and `name`.
 */
declare class LockInfo {

  /**
   * The unique identity of the context where `LockManager.request()` is called. This is the same value as `Client.id`.
   */
  clientId: string;

  /**
   * Mode reported in `LockInfo`. Check whether the value is available before using it.
   */
  mode: LockMode;

  /**
   * Name reported in `LockInfo`. Check whether the value is available before using it.
   */
  name: string;
}
