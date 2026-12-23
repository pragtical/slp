/**
 * Pass an options object to `new IDBVersionChangeEvent()`. Supported fields include `newVersion` and `oldVersion`.
 */
declare class IDBVersionChangeEventInit extends EventInit {

  /**
   * Set the initial `newVersion` value for `IDBVersionChangeEvent`. The `newVersion` read-only property of the `IDBVersionChangeEvent` interface returns the new version number of the database.
   */
  newVersion: number | null;

  /**
   * A number representing the previous version of the database. It defaults to `0`.
   */
  oldVersion: number;
}
