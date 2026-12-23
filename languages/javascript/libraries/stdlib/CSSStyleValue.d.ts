/**
 * The **`CSSStyleValue`** interface of the CSS Typed Object Model API is the base class of all CSS values accessible through the Typed OM API. An instance of this class may be used anywhere a string is expected.
 */
declare class CSSStyleValue {

  /**
   * The `toString()` method of the `CSSStyleValue` interface is a `stringifier` that returns the value formatted as a string of standard CSS text.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSStyleValue/toString)
   */
  toString(): string;

  /**
   * Prototype shared by instances of `CSSStyleValue`. Use it to inspect the instance API.
   */
  static prototype: CSSStyleValue;

  /**
   * Construct an instance with `new CSSStyleValue()`.
   *
   * The **`CSSStyleValue`** interface of the CSS Typed Object Model API is the base class of all CSS values accessible through the Typed OM API. An instance of this class may be used anywhere a string is expected.
   */
  constructor();

  /**
   * The **`parse()`** static method of the CSSStyleValue interface sets a specific CSS property to the specified values and returns the first value as a CSSStyleValue object.
   */
  static parse(property: string, cssText: string): CSSStyleValue;

  /**
   * The **`parseAll()`** static method of the CSSStyleValue interface sets all occurrences of a specific CSS property to the specified value and returns an array of CSSStyleValue objects, each containing one of the supplied values.
   */
  static parseAll(property: string, cssText: string): CSSStyleValue[];
}
