/**
 * Shared array buffer interface. Members include `byteLength`, `slice`, `prototype` and `grow`.
 */
declare class SharedArrayBuffer {

  /**
   * Read-only. The length of the ArrayBuffer (in bytes).
   */
  byteLength: number;

  /**
   * Returns a section of an SharedArrayBuffer.
   */
  slice(begin?: number, end?: number): SharedArrayBuffer;

  /**
   * Prototype providing shared instance members of `SharedArrayBuffer`. Changes can affect existing instances.
   */
  static prototype: SharedArrayBuffer;

  /**
   * Construct an instance with `new SharedArrayBuffer(byteLength)`.
   */
  constructor(byteLength?: number);

  /**
   * Returns true if this SharedArrayBuffer can be grown.
   */
  growable: boolean;

  /**
   * If this SharedArrayBuffer is growable, returns the maximum byte length given during construction; returns the byte length if not.
   */
  maxByteLength: number;

  /**
   * Grows the SharedArrayBuffer to the specified size (in bytes).
   */
  grow(newByteLength?: number): void;

  /**
   * Construct an instance with `new SharedArrayBuffer(byteLength, options)`.
   */
  constructor(byteLength: number, options?: { maxByteLength?: number; });
}
