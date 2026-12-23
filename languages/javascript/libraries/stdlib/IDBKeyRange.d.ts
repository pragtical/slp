/**
 * The **`IDBKeyRange`** interface of the IndexedDB API represents a continuous interval over some data type that is used for keys. Records can be retrieved from IDBObjectStore and IDBIndex objects using keys or a range of keys. You can limit the range using lower and upper bounds. For example, you can iterate over all values of a key in the value range A–Z.
 */
declare class IDBKeyRange {

  /**
   * The **`lower`** read-only property of the IDBKeyRange interface returns the lower bound of the key range.
   */
  lower: any;

  /**
   * The **`lowerOpen`** read-only property of the IDBKeyRange interface returns a boolean indicating whether the lower-bound value is included in the key range.
   */
  lowerOpen: boolean;

  /**
   * The **`upper`** read-only property of the IDBKeyRange interface returns the upper bound of the key range.
   */
  upper: any;

  /**
   * The **`upperOpen`** read-only property of the IDBKeyRange interface returns a boolean indicating whether the upper-bound value is included in the key range.
   */
  upperOpen: boolean;

  /**
   * The **`includes()`** method of the IDBKeyRange interface returns a boolean indicating whether a specified key is inside the key range.
   */
  includes(key: any): boolean;

  /**
   * Prototype shared by instances of `IDBKeyRange`. Use it to inspect the instance API.
   */
  static prototype: IDBKeyRange;

  /**
   * Construct an instance with `new IDBKeyRange()`.
   *
   * The **`IDBKeyRange`** interface of the IndexedDB API represents a continuous interval over some data type that is used for keys. Records can be retrieved from IDBObjectStore and IDBIndex objects using keys or a range of keys. You can limit the range using lower and upper bounds. For example, you can iterate over all values of a key in the value range A–Z.
   */
  constructor();

  /**
   * The **`bound()`** static method of the IDBKeyRange interface creates a new key range with the specified upper and lower bounds. The bounds can be open (that is, the bounds exclude the endpoint values) or closed (that is, the bounds include the endpoint values). By default, the bounds are closed.
   */
  static bound(lower: any, upper: any, lowerOpen?: boolean, upperOpen?: boolean): IDBKeyRange;

  /**
   * The **`lowerBound()`** static method of the IDBKeyRange interface creates a new key range with only a lower bound. By default, it includes the lower endpoint value and is closed.
   */
  static lowerBound(lower: any, open?: boolean): IDBKeyRange;

  /**
   * The **`only()`** static method of the IDBKeyRange interface creates a new key range containing a single value.
   */
  static only(value: any): IDBKeyRange;

  /**
   * The **`upperBound()`** static method of the IDBKeyRange interface creates a new upper-bound key range. By default, it includes the upper endpoint value and is closed.
   */
  static upperBound(upper: any, open?: boolean): IDBKeyRange;
}
