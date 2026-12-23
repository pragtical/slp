/**
 * The **`IDBCursorWithValue`** interface of the IndexedDB API represents a cursor for traversing or iterating over multiple records in a database. It is the same as the IDBCursor, except that it includes the value property.
 */
declare class IDBCursorWithValue extends IDBCursor {

  /**
   * The **`value`** read-only property of the IDBCursorWithValue interface returns the value of the current cursor, whatever that is.
   */
  value: any;

  /**
   * Prototype shared by instances of `IDBCursorWithValue`. Use it to inspect the instance API.
   */
  static prototype: IDBCursorWithValue;

  /**
   * Construct an instance with `new IDBCursorWithValue()`.
   *
   * The **`IDBCursorWithValue`** interface of the IndexedDB API represents a cursor for traversing or iterating over multiple records in a database. It is the same as the IDBCursor, except that it includes the value property.
   */
  constructor();
}
