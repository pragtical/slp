/**
 * The **`StylePropertyMap`** interface of the CSS Typed Object Model API provides a representation of a CSS declaration block that is an alternative to CSSStyleDeclaration.
 */
declare class StylePropertyMap extends StylePropertyMapReadOnly {

  /**
   * The **`append()`** method of the StylePropertyMap interface adds the passed CSS value to the StylePropertyMap with the given property.
   */
  append(property: string, ...values: (CSSStyleValue | string)[]): void;

  /**
   * The **`clear()`** method of the StylePropertyMap interface removes all declarations in the StylePropertyMap.
   */
  clear(): void;

  /**
   * The **`delete()`** method of the StylePropertyMap interface removes the CSS declaration with the given property.
   */
  delete(property: string): void;

  /**
   * The **`set()`** method of the StylePropertyMap interface changes the CSS declaration with the given property.
   */
  set(property: string, ...values: (CSSStyleValue | string)[]): void;

  /**
   * Prototype shared by instances of `StylePropertyMap`. Use it to inspect the instance API.
   */
  static prototype: StylePropertyMap;

  /**
   * Construct an instance with `new StylePropertyMap()`.
   *
   * The **`StylePropertyMap`** interface of the CSS Typed Object Model API provides a representation of a CSS declaration block that is an alternative to CSSStyleDeclaration.
   */
  constructor();
}
