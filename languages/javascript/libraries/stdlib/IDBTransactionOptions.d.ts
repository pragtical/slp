/**
 * Options for idb transaction. Pass to `IDBDatabase.transaction()`. Supported fields include `durability`.
 */
declare class IDBTransactionOptions {

  /**
   * Set the initial `durability` value for `IDBTransaction`. The `durability` read-only property of the `IDBTransaction` interface returns the durability hint the transaction was created with. This is a hint to the user agent of whether to prioritize performance or durability when committing the transaction.
   */
  durability: IDBTransactionDurability;
}
