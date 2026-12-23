/**
 * The **`CSSNumericArray`** interface of the CSS Typed Object Model API contains a list of CSSNumericValue objects.
 */
declare class CSSNumericArray {

  /**
   * The read-only **`length`** property of the CSSNumericArray interface returns the number of CSSNumericValue objects in the list.
   */
  length: number;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: CSSNumericValue, key: number, parent: CSSNumericArray) => void, thisArg?: any): void;

  /**
   * The `entries()` method of the `CSSNumericArray` interface returns a new _array iterator_ that yields `[index, value]` pairs for each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSNumericArray/entries)
   */
  entries(): ArrayIterator<[number, CSSNumericValue]>;

  /**
   * The `keys()` method of the `CSSNumericArray` interface returns a new _array iterator_ that yields the index of each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSNumericArray/keys)
   */
  keys(): ArrayIterator<number>;

  /**
   * The `values()` method of the `CSSNumericArray` interface returns a new _array iterator_ that yields each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSNumericArray/values)
   */
  values(): ArrayIterator<CSSNumericValue>;

  /**
   * Prototype shared by instances of `CSSNumericArray`. Use it to inspect the instance API.
   */
  static prototype: CSSNumericArray;

  /**
   * Construct an instance with `new CSSNumericArray()`.
   *
   * The **`CSSNumericArray`** interface of the CSS Typed Object Model API contains a list of CSSNumericValue objects.
   */
  constructor();
}
