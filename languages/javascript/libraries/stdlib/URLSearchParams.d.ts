/**
 * The **`URLSearchParams`** interface defines utility methods to work with the query string of a URL.
 */
declare class URLSearchParams {

  /**
   * The **`size`** read-only property of the URLSearchParams interface indicates the total number of search parameter entries.
   */
  size: number;

  /**
   * The **`append()`** method of the URLSearchParams interface appends a specified key/value pair as a new search parameter.
   */
  append(name: string, value: string): void;

  /**
   * The **`delete()`** method of the URLSearchParams interface deletes specified parameters and their associated value(s) from the list of all search parameters.
   */
  delete(name: string, value?: string): void;

  /**
   * The **`get()`** method of the URLSearchParams interface returns the first value associated to the given search parameter.
   */
  get(name: string): string | null;

  /**
   * The **`getAll()`** method of the URLSearchParams interface returns all the values associated with a given search parameter as an array.
   */
  getAll(name: string): string[];

  /**
   * The **`has()`** method of the URLSearchParams interface returns a boolean value that indicates whether the specified parameter is in the search parameters.
   */
  has(name: string, value?: string): boolean;

  /**
   * The **`set()`** method of the URLSearchParams interface sets the value associated with a given search parameter to the given value. If there were several matching values, this method deletes the others. If the search parameter doesn't exist, this method creates it.
   */
  set(name: string, value: string): void;

  /**
   * The **`URLSearchParams.sort()`** method sorts all key/value pairs contained in this object in place and returns undefined. Key/value pairs are sorted by the values of the UTF-16 code units of the keys. This method uses a stable sorting algorithm (i.e., the relative order between key/value pairs with equal keys will be preserved).
   */
  sort(): void;

  /**
   * The `toString()` method of the `URLSearchParams` interface returns a query string suitable for use in a URL.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/URLSearchParams/toString)
   */
  toString(): string;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: string, key: string, parent: URLSearchParams) => void, thisArg?: any): void;

  /**
   * Returns an array of key, value pairs for every entry in the search params.
   */
  entries(): URLSearchParamsIterator<[string, string]>;

  /**
   * Returns a list of keys in the search params.
   */
  keys(): URLSearchParamsIterator<string>;

  /**
   * Returns a list of values in the search params.
   */
  values(): URLSearchParamsIterator<string>;

  /**
   * Prototype shared by instances of `URLSearchParams`. Use it to inspect the instance API.
   */
  static prototype: URLSearchParams;

  /**
   * Construct an instance with `new URLSearchParams(init)`.
   *
   * The **`URLSearchParams`** interface defines utility methods to work with the query string of a URL.
   */
  constructor(init?: string[][] | Record<string, string> | string | URLSearchParams);
}
