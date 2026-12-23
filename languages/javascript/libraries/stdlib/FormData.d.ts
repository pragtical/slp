/**
 * The **`FormData`** interface provides a way to construct a set of key/value pairs representing form fields and their values, which can be sent using the fetch(), XMLHttpRequest.send() or navigator.sendBeacon() methods. It uses the same format a form would use if the encoding type were set to "multipart/form-data".
 */
declare class FormData {

  /**
   * The **`append()`** method of the FormData interface appends a new value onto an existing key inside a FormData object, or adds the key if it does not already exist.
   */
  append(name: string, value: string | Blob): void;

  /**
   * The `append()` method of the `FormData` interface appends a new value onto an existing key inside a `FormData` object, or adds the key if it does not already exist.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/FormData/append)
   */
  append(name: string, value: string): void;

  /**
   * The `append()` method of the `FormData` interface appends a new value onto an existing key inside a `FormData` object, or adds the key if it does not already exist.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/FormData/append)
   */
  append(name: string, blobValue: Blob, filename?: string): void;

  /**
   * The **`delete()`** method of the FormData interface deletes a key and its value(s) from a FormData object.
   */
  delete(name: string): void;

  /**
   * The **`get()`** method of the FormData interface returns the first value associated with a given key from within a FormData object. If you expect multiple values and want all of them, use the getAll() method instead.
   */
  get(name: string): FormDataEntryValue | null;

  /**
   * The **`getAll()`** method of the FormData interface returns all the values associated with a given key from within a FormData object.
   */
  getAll(name: string): FormDataEntryValue[];

  /**
   * The **`has()`** method of the FormData interface returns whether a FormData object contains a certain key.
   */
  has(name: string): boolean;

  /**
   * The **`set()`** method of the FormData interface sets a new value for an existing key inside a FormData object, or adds the key/value if it does not already exist.
   */
  set(name: string, value: string | Blob): void;

  /**
   * The `set()` method of the `FormData` interface sets a new value for an existing key inside a `FormData` object, or adds the key/value if it does not already exist.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/FormData/set)
   */
  set(name: string, value: string): void;

  /**
   * The `set()` method of the `FormData` interface sets a new value for an existing key inside a `FormData` object, or adds the key/value if it does not already exist.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/FormData/set)
   */
  set(name: string, blobValue: Blob, filename?: string): void;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: FormDataEntryValue, key: string, parent: FormData) => void, thisArg?: any): void;

  /**
   * Returns an array of key, value pairs for every entry in the list.
   */
  entries(): FormDataIterator<[string, FormDataEntryValue]>;

  /**
   * Returns a list of keys in the list.
   */
  keys(): FormDataIterator<string>;

  /**
   * Returns a list of values in the list.
   */
  values(): FormDataIterator<FormDataEntryValue>;

  /**
   * Prototype shared by instances of `FormData`. Use it to inspect the instance API.
   */
  static prototype: FormData;

  /**
   * Construct an instance with `new FormData(form, submitter)`.
   *
   * The **`FormData`** interface provides a way to construct a set of key/value pairs representing form fields and their values, which can be sent using the fetch(), XMLHttpRequest.send() or navigator.sendBeacon() methods. It uses the same format a form would use if the encoding type were set to "multipart/form-data".
   */
  constructor(form?: HTMLFormElement, submitter?: HTMLElement | null);
}
