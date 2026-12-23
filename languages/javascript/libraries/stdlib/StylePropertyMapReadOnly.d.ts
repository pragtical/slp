/**
 * The **`StylePropertyMapReadOnly`** interface of the CSS Typed Object Model API provides a read-only representation of a CSS declaration block that is an alternative to CSSStyleDeclaration. Retrieve an instance of this interface using Element.computedStyleMap().
 */
declare class StylePropertyMapReadOnly {

  /**
   * The **`size`** read-only property of the StylePropertyMapReadOnly interface returns an unsigned long integer containing the size of the StylePropertyMapReadOnly object.
   */
  size: number;

  /**
   * The **`get()`** method of the StylePropertyMapReadOnly interface returns a CSSStyleValue object for the first value of the specified property.
   */
  get(property: string): undefined | CSSStyleValue;

  /**
   * The **`getAll()`** method of the StylePropertyMapReadOnly interface returns an array of CSSStyleValue objects containing the values for the provided property.
   */
  getAll(property: string): CSSStyleValue[];

  /**
   * The **`has()`** method of the StylePropertyMapReadOnly interface indicates whether the specified property is in the StylePropertyMapReadOnly object.
   */
  has(property: string): boolean;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: CSSStyleValue[], key: string, parent: StylePropertyMapReadOnly) => void, thisArg?: any): void;

  /**
   * The `StylePropertyMapReadOnly.entries()` method returns an array of a given object's own enumerable property `[key, value]` pairs, in the same order as that provided by a `for...in` loop (the difference being that a for-in loop enumerates properties in the prototype chain as well).
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/StylePropertyMapReadOnly/entries)
   */
  entries(): StylePropertyMapReadOnlyIterator<[string, Iterable<CSSStyleValue>]>;

  /**
   * The `StylePropertyMapReadOnly.keys()` method returns a new _array iterator_ containing the keys for each item in `StylePropertyMapReadOnly`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/StylePropertyMapReadOnly/keys)
   */
  keys(): StylePropertyMapReadOnlyIterator<string>;

  /**
   * The `StylePropertyMapReadOnly.values()` method returns a new _array iterator_ containing the values for each index in the `StylePropertyMapReadOnly` object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/StylePropertyMapReadOnly/values)
   */
  values(): StylePropertyMapReadOnlyIterator<Iterable<CSSStyleValue>>;

  /**
   * Prototype shared by instances of `StylePropertyMapReadOnly`. Use it to inspect the instance API.
   */
  static prototype: StylePropertyMapReadOnly;

  /**
   * Construct an instance with `new StylePropertyMapReadOnly()`.
   *
   * The **`StylePropertyMapReadOnly`** interface of the CSS Typed Object Model API provides a read-only representation of a CSS declaration block that is an alternative to CSSStyleDeclaration. Retrieve an instance of this interface using Element.computedStyleMap().
   */
  constructor();
}
