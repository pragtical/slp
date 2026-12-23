/**
 * The **`IDBFactory`** interface of the IndexedDB API lets applications asynchronously access the indexed databases. The object that implements the interface is window.indexedDB. You open — that is, create and access — and delete a database with this object, and not directly with IDBFactory.
 */
declare class IDBFactory {

  /**
   * The **`cmp()`** method of the IDBFactory interface compares two values as keys to determine equality and ordering for IndexedDB operations, such as storing and iterating.
   */
  cmp(first: any, second: any): number;

  /**
   * The **`databases`** method of the IDBFactory interface returns a Promise that fulfills with an array of objects containing the name and version of all the available databases.
   */
  databases(): Promise<IDBDatabaseInfo[]>;

  /**
   * The **`deleteDatabase()`** method of the IDBFactory interface requests the deletion of a database. The method returns an IDBOpenDBRequest object immediately, and performs the deletion operation asynchronously.
   */
  deleteDatabase(name: string): IDBOpenDBRequest;

  /**
   * The **`open()`** method of the IDBFactory interface requests opening a connection to a database.
   */
  open(name: string, version?: number): IDBOpenDBRequest;

  /**
   * Prototype shared by instances of `IDBFactory`. Use it to inspect the instance API.
   */
  static prototype: IDBFactory;

  /**
   * Construct an instance with `new IDBFactory()`.
   *
   * The **`IDBFactory`** interface of the IndexedDB API lets applications asynchronously access the indexed databases. The object that implements the interface is window.indexedDB. You open — that is, create and access — and delete a database with this object, and not directly with IDBFactory.
   */
  constructor();
}
