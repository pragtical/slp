/**
 * Options for idb object store. Pass to `IDBDatabase.createObjectStore()`. Supported fields include `autoIncrement` and `keyPath`.
 */
declare class IDBObjectStoreParameters {

  /**
   * The `autoIncrement` read-only property of the `IDBObjectStore` interface returns the value of the auto increment flag for this object store.
   */
  autoIncrement: boolean;

  /**
   * The `keyPath` read-only property of the `IDBObjectStore` interface returns the key path of this object store.
   */
  keyPath: string | string[] | null;
}
