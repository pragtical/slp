/**
 * Web transport hash interface. Members include `algorithm` and `value`.
 */
declare class WebTransportHash {

  /**
   * A string with the value: `sha-256` (case-insensitive).
   */
  algorithm: string;

  /**
   * An `ArrayBuffer`, `TypedArray` or `DataView` containing the hash value.
   */
  value: BufferSource;
}
