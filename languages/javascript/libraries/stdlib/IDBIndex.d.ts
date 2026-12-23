/**
 * **`IDBIndex`** interface of the IndexedDB API provides asynchronous access to an index in a database. An index is a kind of object store for looking up records in another object store, called the referenced object store. You use this interface to retrieve data.
 */
declare class IDBIndex {

  /**
   * The **`keyPath`** property of the IDBIndex interface returns the key path of the current index. If null, this index is not auto-populated.
   */
  keyPath: string | string[];

  /**
   * The **`multiEntry`** read-only property of the IDBIndex interface returns a boolean value that affects how the index behaves when the result of evaluating the index's key path yields an array.
   */
  multiEntry: boolean;

  /**
   * The **`name`** property of the IDBIndex interface contains a string which names the index.
   */
  name: string;

  /**
   * The **`objectStore`** property of the IDBIndex interface returns the object store referenced by the current index.
   */
  objectStore: IDBObjectStore;

  /**
   * The **`unique`** read-only property returns a boolean that states whether the index allows duplicate keys.
   */
  unique: boolean;

  /**
   * The **`count()`** method of the IDBIndex interface returns an IDBRequest object, and in a separate thread, returns the number of records within a key range.
   */
  count(query?: IDBValidKey | IDBKeyRange): IDBRequest<number>;

  /**
   * The **`get()`** method of the IDBIndex interface returns an IDBRequest object, and, in a separate thread, finds either the value in the referenced object store that corresponds to the given key or the first corresponding value, if key is set to an IDBKeyRange.
   */
  get(query: IDBValidKey | IDBKeyRange): IDBRequest<any>;

  /**
   * The **`getAll()`** method of the IDBIndex interface retrieves all objects that are inside the index.
   */
  getAll(queryOrOptions?: IDBValidKey | IDBKeyRange | null, count?: number): IDBRequest<any[]>;

  /**
   * The **`getAllKeys()`** method of the IDBIndex interface asynchronously retrieves the primary keys of all objects inside the index, setting them as the result of the request object.
   */
  getAllKeys(queryOrOptions?: IDBValidKey | IDBKeyRange | null, count?: number): IDBRequest<IDBValidKey[]>;

  /**
   * The **`getKey()`** method of the IDBIndex interface returns an IDBRequest object, and, in a separate thread, finds either the primary key that corresponds to the given key in this index or the first corresponding primary key, if key is set to an IDBKeyRange.
   */
  getKey(query: IDBValidKey | IDBKeyRange): IDBRequest<IDBValidKey | undefined>;

  /**
   * The **`openCursor()`** method of the IDBIndex interface returns an IDBRequest object, and, in a separate thread, creates a cursor over the specified key range.
   */
  openCursor(query?: IDBValidKey | IDBKeyRange | null, direction?: IDBCursorDirection): IDBRequest<IDBCursorWithValue | null>;

  /**
   * The **`openKeyCursor()`** method of the IDBIndex interface returns an IDBRequest object, and, in a separate thread, creates a cursor over the specified key range, as arranged by this index.
   */
  openKeyCursor(query?: IDBValidKey | IDBKeyRange | null, direction?: IDBCursorDirection): IDBRequest<IDBCursor | null>;

  /**
   * Prototype shared by instances of `IDBIndex`. Use it to inspect the instance API.
   */
  static prototype: IDBIndex;

  /**
   * Construct an instance with `new IDBIndex()`.
   *
   * **`IDBIndex`** interface of the IndexedDB API provides asynchronous access to an index in a database. An index is a kind of object store for looking up records in another object store, called the referenced object store. You use this interface to retrieve data.
   */
  constructor();
}
