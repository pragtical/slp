/**
 * The **`IDBObjectStore`** interface of the IndexedDB API represents an object store in a database. Records within an object store are sorted according to their keys. This sorting enables fast insertion, look-up, and ordered retrieval.
 */
declare class IDBObjectStore {

  /**
   * The **`autoIncrement`** read-only property of the IDBObjectStore interface returns the value of the auto increment flag for this object store.
   */
  autoIncrement: boolean;

  /**
   * The **`indexNames`** read-only property of the IDBObjectStore interface returns a list of the names of indexes on objects in this object store.
   */
  indexNames: DOMStringList;

  /**
   * The **`keyPath`** read-only property of the IDBObjectStore interface returns the key path of this object store.
   */
  keyPath: string | string[] | null;

  /**
   * The **`name`** property of the IDBObjectStore interface indicates the name of this object store.
   */
  name: string;

  /**
   * The **`transaction`** read-only property of the IDBObjectStore interface returns the transaction object to which this object store belongs.
   */
  transaction: IDBTransaction;

  /**
   * The **`add()`** method of the IDBObjectStore interface returns an IDBRequest object, and, in a separate thread, creates a structured clone of the value, and stores the cloned value in the object store. This is for adding new records to an object store.
   */
  add(value: any, key?: IDBValidKey): IDBRequest<IDBValidKey>;

  /**
   * The **`clear()`** method of the IDBObjectStore interface creates and immediately returns an IDBRequest object, and clears this object store in a separate thread. This is for deleting all the current data out of an object store.
   */
  clear(): IDBRequest<undefined>;

  /**
   * The **`count()`** method of the IDBObjectStore interface returns an IDBRequest object, and, in a separate thread, returns the total number of records that match the provided key or IDBKeyRange. If no arguments are provided, it returns the total number of records in the store.
   */
  count(query?: IDBValidKey | IDBKeyRange): IDBRequest<number>;

  /**
   * The **`createIndex()`** method of the IDBObjectStore interface creates and returns a new IDBIndex object in the connected database. It creates a new field/column defining a new data point for each database record to contain.
   */
  createIndex(name: string, keyPath: string | string[], options?: IDBIndexParameters): IDBIndex;

  /**
   * The **`delete()`** method of the IDBObjectStore interface returns an IDBRequest object, and, in a separate thread, deletes the specified record or records.
   */
  delete(query: IDBValidKey | IDBKeyRange): IDBRequest<undefined>;

  /**
   * The **`deleteIndex()`** method of the IDBObjectStore interface destroys the index with the specified name in the connected database, used during a version upgrade.
   */
  deleteIndex(name: string): void;

  /**
   * The **`get()`** method of the IDBObjectStore interface returns an IDBRequest object, and, in a separate thread, returns the object selected by the specified key. This is for retrieving specific records from an object store.
   */
  get(query: IDBValidKey | IDBKeyRange): IDBRequest<any>;

  /**
   * The **`getAll()`** method of the IDBObjectStore interface returns an IDBRequest object containing all objects in the object store matching the specified parameter or all objects in the store if no parameters are given.
   */
  getAll(queryOrOptions?: IDBValidKey | IDBKeyRange | null, count?: number): IDBRequest<any[]>;

  /**
   * The **`getAllKeys()`** method of the IDBObjectStore interface returns an IDBRequest object retrieves record keys for all objects in the object store matching the specified parameter or all objects in the store if no parameters are given.
   */
  getAllKeys(queryOrOptions?: IDBValidKey | IDBKeyRange | null, count?: number): IDBRequest<IDBValidKey[]>;

  /**
   * The **`getKey()`** method of the IDBObjectStore interface returns an IDBRequest object, and, in a separate thread, returns the key selected by the specified query. This is for retrieving specific records from an object store.
   */
  getKey(query: IDBValidKey | IDBKeyRange): IDBRequest<IDBValidKey | undefined>;

  /**
   * The **`index()`** method of the IDBObjectStore interface opens a named index in the current object store, after which it can be used to, for example, return a series of records sorted by that index using a cursor.
   */
  index(name: string): IDBIndex;

  /**
   * The **`openCursor()`** method of the IDBObjectStore interface returns an IDBRequest object, and, in a separate thread, returns a new IDBCursorWithValue object. Used for iterating through an object store with a cursor.
   */
  openCursor(query?: IDBValidKey | IDBKeyRange | null, direction?: IDBCursorDirection): IDBRequest<IDBCursorWithValue | null>;

  /**
   * The **`openKeyCursor()`** method of the IDBObjectStore interface returns an IDBRequest object whose result will be set to an IDBCursor that can be used to iterate through matching results. Used for iterating through the keys of an object store with a cursor.
   */
  openKeyCursor(query?: IDBValidKey | IDBKeyRange | null, direction?: IDBCursorDirection): IDBRequest<IDBCursor | null>;

  /**
   * The **`put()`** method of the IDBObjectStore interface updates a given record in a database, or inserts a new record if the given item does not already exist.
   */
  put(value: any, key?: IDBValidKey): IDBRequest<IDBValidKey>;

  /**
   * The **`createIndex()`** method of the IDBObjectStore interface creates and returns a new IDBIndex object in the connected database. It creates a new field/column defining a new data point for each database record to contain.
   */
  createIndex(name: string, keyPath: string | Iterable<string>, options?: IDBIndexParameters): IDBIndex;

  /**
   * Prototype shared by instances of `IDBObjectStore`. Use it to inspect the instance API.
   */
  static prototype: IDBObjectStore;

  /**
   * Construct an instance with `new IDBObjectStore()`.
   *
   * The **`IDBObjectStore`** interface of the IndexedDB API represents an object store in a database. Records within an object store are sorted according to their keys. This sorting enables fast insertion, look-up, and ordered retrieval.
   */
  constructor();
}
