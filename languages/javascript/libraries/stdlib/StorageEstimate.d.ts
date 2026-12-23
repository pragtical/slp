/**
 * Storage estimate interface. Returned by `StorageManager.estimate()`.
 */
declare class StorageEstimate {

  /**
   * A numeric value in bytes which provides a conservative approximation of the total storage the user's device or computer has available for the site origin or Web app. It's possible that there's more than this amount of space available though you can't rely on that being the case.
   */
  quota: number;

  /**
   * A numeric value in bytes approximating the amount of storage space currently being used by the site or Web app, out of the available space as indicated by `quota`. Unit is byte.
   */
  usage: number;
}
