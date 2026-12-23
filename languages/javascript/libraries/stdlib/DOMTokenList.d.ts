/**
 * The **`DOMTokenList`** interface represents a set of space-separated tokens. Such a set is returned by Element.classList or HTMLLinkElement.relList, and many others.
 */
declare class DOMTokenList {

  /**
   * The read-only **`length`** property of the DOMTokenList interface is an integer representing the number of objects stored in the object.
   */
  length: number;

  /**
   * The **`value`** property of the DOMTokenList interface is a stringifier that returns the value of the list serialized as a string, or clears and sets the list to the given value.
   */
  value: string;

  /**
   * The `toString()` `stringifier` method of the `DOMTokenList` interface returns the values of the token list serialized as a string. The return value is a space-separated list of tokens equal to the `DOMTokenList.value` property.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/DOMTokenList/toString)
   */
  toString(): string;

  /**
   * The **`add()`** method of the DOMTokenList interface adds the given tokens to the list, omitting any that are already present.
   */
  add(...tokens: string[]): void;

  /**
   * The **`contains()`** method of the DOMTokenList interface returns a boolean value — true if the underlying list contains the given token, otherwise false.
   */
  contains(token: string): boolean;

  /**
   * The **`item()`** method of the DOMTokenList interface returns an item in the list, determined by its position in the list, its index.
   */
  item(index: number): string | null;

  /**
   * The **`remove()`** method of the DOMTokenList interface removes the specified tokens from the list.
   */
  remove(...tokens: string[]): void;

  /**
   * The **`replace()`** method of the DOMTokenList interface replaces an existing token with a new token. If the first token doesn't exist, replace() returns false immediately, without adding the new token to the token list.
   */
  replace(token: string, newToken: string): boolean;

  /**
   * The **`supports()`** method of the DOMTokenList interface returns true if a given token is in the associated attribute's supported tokens. This method is intended to support feature detection.
   */
  supports(token: string): boolean;

  /**
   * The **`toggle()`** method of the DOMTokenList interface removes an existing token from the list and returns false. If the token doesn't exist it's added and the function returns true.
   */
  toggle(token: string, force?: boolean): boolean;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: string, key: number, parent: DOMTokenList) => void, thisArg?: any): void;

  /**
   * The `entries()` method of the `DOMTokenList` interface returns an `iterator` allowing you to go through all key/value pairs contained in this object. The values are `Array`s which have [key, value] pairs, each representing a single token.
   */
  entries(): ArrayIterator<[number, string]>;

  /**
   * The `keys()` method of the `DOMTokenList` interface returns an `iterator` allowing you to go through all keys contained in this object. The keys are unsigned integers.
   */
  keys(): ArrayIterator<number>;

  /**
   * The `values()` method of the `DOMTokenList` interface returns an `iterator` allowing the caller to go through all values contained in the `DOMTokenList`. The individual values are strings.
   */
  values(): ArrayIterator<string>;

  /**
   * Prototype shared by instances of `DOMTokenList`. Use it to inspect the instance API.
   */
  static prototype: DOMTokenList;

  /**
   * Construct an instance with `new DOMTokenList()`.
   *
   * The **`DOMTokenList`** interface represents a set of space-separated tokens. Such a set is returned by Element.classList or HTMLLinkElement.relList, and many others.
   */
  constructor();
}
