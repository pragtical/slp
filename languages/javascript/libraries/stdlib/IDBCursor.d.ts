/**
 * The **`IDBCursor`** interface of the IndexedDB API represents a cursor for traversing or iterating over multiple records in a database.
 */
declare class IDBCursor {

  /**
   * The **`direction`** read-only property of the IDBCursor interface is a string that returns the direction of traversal of the cursor (set using IDBObjectStore.openCursor for example). See the Value section below for possible values.
   */
  direction: IDBCursorDirection;

  /**
   * The **`key`** read-only property of the IDBCursor interface returns the key for the record at the cursor's position. If the cursor is outside its range, this is set to undefined. The cursor's key can be any data type.
   */
  key: IDBValidKey;

  /**
   * The **`primaryKey`** read-only property of the IDBCursor interface returns the cursor's current effective key. If the cursor is currently being iterated or has iterated outside its range, this is set to undefined. The cursor's primary key can be any data type.
   */
  primaryKey: IDBValidKey;

  /**
   * The **`request`** read-only property of the IDBCursor interface returns the IDBRequest used to obtain the cursor.
   */
  request: IDBRequest;

  /**
   * The **`source`** read-only property of the IDBCursor interface returns the IDBObjectStore or IDBIndex that the cursor is iterating over. This function never returns null or throws an exception, even if the cursor is currently being iterated, has iterated past its end, or its transaction is not active.
   */
  source: IDBObjectStore | IDBIndex;

  /**
   * The **`advance()`** method of the IDBCursor interface sets the number of times a cursor should move its position forward.
   */
  advance(count: number): void;

  /**
   * The **`continue()`** method of the IDBCursor interface advances the cursor to the next position along its direction, to the item whose key matches the optional key parameter. If no key is specified, the cursor advances to the immediate next position, based on its direction.
   */
  continue(key?: IDBValidKey): void;

  /**
   * The **`continuePrimaryKey()`** method of the IDBCursor interface advances the cursor to the item whose key matches the key parameter as well as whose primary key matches the primary key parameter.
   */
  continuePrimaryKey(key: IDBValidKey, primaryKey: IDBValidKey): void;

  /**
   * The **`delete()`** method of the IDBCursor interface returns an IDBRequest object, and, in a separate thread, deletes the record at the cursor's position, without changing the cursor's position. Once the record is deleted, the cursor's value is set to null.
   */
  delete(): IDBRequest<undefined>;

  /**
   * The **`update()`** method of the IDBCursor interface returns an IDBRequest object, and, in a separate thread, updates the value at the current position of the cursor in the object store. If the cursor points to a record that has just been deleted, a new record is created.
   */
  update(value: any): IDBRequest<IDBValidKey>;

  /**
   * Prototype shared by instances of `IDBCursor`. Use it to inspect the instance API.
   */
  static prototype: IDBCursor;

  /**
   * Construct an instance with `new IDBCursor()`.
   *
   * The **`IDBCursor`** interface of the IndexedDB API represents a cursor for traversing or iterating over multiple records in a database.
   */
  constructor();
}
