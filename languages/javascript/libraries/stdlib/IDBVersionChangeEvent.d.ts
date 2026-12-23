/**
 * The **`IDBVersionChangeEvent`** interface of the IndexedDB API indicates that the version of the database has changed, as the result of an onupgradeneeded event handler function.
 */
declare class IDBVersionChangeEvent extends Event {

  /**
   * The **`newVersion`** read-only property of the IDBVersionChangeEvent interface returns the new version number of the database.
   */
  newVersion: number | null;

  /**
   * The **`oldVersion`** read-only property of the IDBVersionChangeEvent interface returns the old version number of the database.
   */
  oldVersion: number;

  /**
   * Prototype shared by instances of `IDBVersionChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: IDBVersionChangeEvent;

  /**
   * Construct an instance with `new IDBVersionChangeEvent(type, eventInitDict)`.
   *
   * The **`IDBVersionChangeEvent`** interface of the IndexedDB API indicates that the version of the database has changed, as the result of an onupgradeneeded event handler function.
   */
  constructor(type: string, eventInitDict?: IDBVersionChangeEventInit);
}
