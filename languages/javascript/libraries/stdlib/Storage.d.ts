/**
 * The **`Storage`** interface of the Web Storage API provides access to a particular domain's session or local storage. It allows, for example, the addition, modification, or deletion of stored data items.
 */
declare class Storage {

  /**
   * The **`length`** read-only property of the Storage interface returns the number of data items stored in a given Storage object.
   */
  length: number;

  /**
   * The **`clear()`** method of the Storage interface clears all keys stored in a given Storage object.
   */
  clear(): void;

  /**
   * The **`getItem()`** method of the Storage interface, when passed a key name, will return that key's value, or null if the key does not exist, in the given Storage object.
   */
  getItem(key: string): string | null;

  /**
   * The **`key()`** method of the Storage interface, when passed a number n, returns the name of the nth key in a given Storage object. The order of keys is user-agent defined, so you should not rely on it.
   */
  key(index: number): string | null;

  /**
   * The **`removeItem()`** method of the Storage interface, when passed a key name, will remove that key from the given Storage object if it exists. The Storage interface of the Web Storage API provides access to a particular domain's session or local storage.
   */
  removeItem(key: string): void;

  /**
   * The **`setItem()`** method of the Storage interface, when passed a key name and value, will add that key to the given Storage object, or update that key's value if it already exists.
   */
  setItem(key: string, value: string): void;

  /**
   * Prototype shared by instances of `Storage`. Use it to inspect the instance API.
   */
  static prototype: Storage;

  /**
   * Construct an instance with `new Storage()`.
   *
   * The **`Storage`** interface of the Web Storage API provides access to a particular domain's session or local storage. It allows, for example, the addition, modification, or deletion of stored data items.
   */
  constructor();
}
