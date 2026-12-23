/**
 * The **`CSSUnparsedValue`** interface of the CSS Typed Object Model API represents property values that reference custom properties. It consists of a list of string fragments and variable references.
 */
declare class CSSUnparsedValue extends CSSStyleValue {

  /**
   * The **`length`** read-only property of the CSSUnparsedValue interface returns the number of items in the object.
   */
  length: number;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: CSSUnparsedSegment, key: number, parent: CSSUnparsedValue) => void, thisArg?: any): void;

  /**
   * The `entries()` method of the `CSSUnparsedValue` interface returns a new _array iterator_ that yields `[index, value]` pairs for each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSUnparsedValue/entries)
   */
  entries(): ArrayIterator<[number, CSSUnparsedSegment]>;

  /**
   * The `keys()` method of the `CSSUnparsedValue` interface returns a new _array iterator_ that yields the index of each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSUnparsedValue/keys)
   */
  keys(): ArrayIterator<number>;

  /**
   * The `values()` method of the `CSSUnparsedValue` interface returns a new _array iterator_ that yields each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSUnparsedValue/values)
   */
  values(): ArrayIterator<CSSUnparsedSegment>;

  /**
   * Prototype shared by instances of `CSSUnparsedValue`. Use it to inspect the instance API.
   */
  static prototype: CSSUnparsedValue;

  /**
   * Construct an instance with `new CSSUnparsedValue(members)`.
   *
   * The **`CSSUnparsedValue`** interface of the CSS Typed Object Model API represents property values that reference custom properties. It consists of a list of string fragments and variable references.
   */
  constructor(members: CSSUnparsedSegment[]);
}
