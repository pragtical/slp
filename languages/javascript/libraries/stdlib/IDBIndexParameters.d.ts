/**
 * Options for idb index. Pass to `IDBObjectStore.createIndex()`. Supported fields include `multiEntry` and `unique`.
 */
declare class IDBIndexParameters {

  /**
   * The `multiEntry` read-only property of the `IDBIndex` interface returns a boolean value that affects how the index behaves when the result of evaluating the index's key path yields an array.
   */
  multiEntry: boolean;

  /**
   * The `unique` read-only property returns a boolean that states whether the index allows duplicate keys.
   */
  unique: boolean;
}
