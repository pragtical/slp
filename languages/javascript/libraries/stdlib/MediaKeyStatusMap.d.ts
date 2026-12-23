/**
 * The **`MediaKeyStatusMap`** interface of the Encrypted Media Extensions API is a read-only map of media key statuses by key IDs. Available only in secure contexts.
 */
declare class MediaKeyStatusMap {

  /**
   * The **`size`** read-only property of the MediaKeyStatusMap interface returns the number of key/value paIrs in the status map.
   */
  size: number;

  /**
   * The **`get()`** method of the MediaKeyStatusMap interface returns the status value associated with the given key, or undefined if there is none.
   */
  get(keyId: BufferSource): MediaKeyStatus | undefined;

  /**
   * The **`has()`** method of the MediaKeyStatusMap interface returns a Boolean, asserting whether a value has been associated with the given key.
   */
  has(keyId: BufferSource): boolean;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: MediaKeyStatus, key: BufferSource, parent: MediaKeyStatusMap) => void, thisArg?: any): void;

  /**
   * The `entries()` method of the `MediaKeyStatusMap` interface returns a new Iterator object, containing an array of \[key, value] pairs for each element in the status map, in insertion order.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/MediaKeyStatusMap/entries)
   */
  entries(): MediaKeyStatusMapIterator<[BufferSource, MediaKeyStatus]>;

  /**
   * The `keys()` method of the `MediaKeyStatusMap` interface returns a new Iterator object, containing keys for each element in the status map, in insertion order.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/MediaKeyStatusMap/keys)
   */
  keys(): MediaKeyStatusMapIterator<BufferSource>;

  /**
   * The `values()` method of the `MediaKeyStatusMap` interface returns a new Iterator object, containing values for each element in the status map, in insertion order.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/MediaKeyStatusMap/values)
   */
  values(): MediaKeyStatusMapIterator<MediaKeyStatus>;

  /**
   * Prototype shared by instances of `MediaKeyStatusMap`. Use it to inspect the instance API.
   */
  static prototype: MediaKeyStatusMap;

  /**
   * Construct an instance with `new MediaKeyStatusMap()`.
   *
   * The **`MediaKeyStatusMap`** interface of the Encrypted Media Extensions API is a read-only map of media key statuses by key IDs. Available only in secure contexts.
   */
  constructor();
}
