/**
 * The **`Headers`** interface of the Fetch API allows you to perform various actions on HTTP request and response headers. These actions include retrieving, setting, adding to, and removing headers from the list of the request's headers.
 */
declare class Headers {

  /**
   * The **`append()`** method of the Headers interface appends a new value onto an existing header inside a Headers object, or adds the header if it does not already exist.
   */
  append(name: string, value: string): void;

  /**
   * The **`delete()`** method of the Headers interface deletes a header from the current Headers object.
   */
  delete(name: string): void;

  /**
   * The **`get()`** method of the Headers interface returns a byte string of all the values of a header within a Headers object with a given name. If the requested header doesn't exist in the Headers object, it returns null.
   */
  get(name: string): string | null;

  /**
   * The **`getSetCookie()`** method of the Headers interface returns an array containing the values of all Set-Cookie headers associated with a response. This allows Headers objects to handle having multiple Set-Cookie headers, which wasn't possible prior to its implementation.
   */
  getSetCookie(): string[];

  /**
   * The **`has()`** method of the Headers interface returns a boolean stating whether a Headers object contains a certain header.
   */
  has(name: string): boolean;

  /**
   * The **`set()`** method of the Headers interface sets a new value for an existing header inside a Headers object, or adds the header if it does not already exist.
   */
  set(name: string, value: string): void;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: string, key: string, parent: Headers) => void, thisArg?: any): void;

  /**
   * Returns an iterator allowing to go through all key/value pairs contained in this object.
   */
  entries(): HeadersIterator<[string, string]>;

  /**
   * Returns an iterator allowing to go through all keys of the key/value pairs contained in this object.
   */
  keys(): HeadersIterator<string>;

  /**
   * Returns an iterator allowing to go through all values of the key/value pairs contained in this object.
   */
  values(): HeadersIterator<string>;

  /**
   * Prototype shared by instances of `Headers`. Use it to inspect the instance API.
   */
  static prototype: Headers;

  /**
   * Construct an instance with `new Headers(init)`.
   *
   * The **`Headers`** interface of the Fetch API allows you to perform various actions on HTTP request and response headers. These actions include retrieving, setting, adding to, and removing headers from the list of the request's headers.
   */
  constructor(init?: HeadersInit);
}
