/**
 * The **`DOMStringList`** interface is a legacy type returned by some APIs and represents a non-modifiable list of strings (DOMString).
 */
declare class DOMStringList {

  /**
   * The read-only **`length`** property indicates the number of strings in the DOMStringList.
   */
  length: number;

  /**
   * The **`contains()`** method returns a boolean indicating whether the given string is in the list.
   */
  contains(string: string): boolean;

  /**
   * The **`item()`** method returns a string from a DOMStringList by index.
   */
  item(index: number): string | null;

  /**
   * Prototype shared by instances of `DOMStringList`. Use it to inspect the instance API.
   */
  static prototype: DOMStringList;

  /**
   * Construct an instance with `new DOMStringList()`.
   *
   * The **`DOMStringList`** interface is a legacy type returned by some APIs and represents a non-modifiable list of strings (DOMString).
   */
  constructor();
}
