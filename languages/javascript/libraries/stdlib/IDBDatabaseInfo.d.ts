/**
 * Idb database info interface. Returned by `IDBFactory.databases()`.
 */
declare class IDBDatabaseInfo {

  /**
   * Name reported in `IDBDatabaseInfo`. Check whether the value is available before using it.
   */
  name: string;

  /**
   * Version reported in `IDBDatabaseInfo`. Check whether the value is available before using it.
   */
  version: number;
}
