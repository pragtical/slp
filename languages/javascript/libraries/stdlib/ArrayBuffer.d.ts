/**
 * Represents a raw buffer of binary data, which is used to store data for the different typed arrays. ArrayBuffers cannot be read from or written to directly, but can be passed to a typed array or DataView Object to interpret the raw buffer as needed.
 */
declare class ArrayBuffer {

  /**
   * Construct an instance with `new ArrayBuffer()`.
   */
  constructor();

  /**
   * If this ArrayBuffer is resizable, returns the maximum byte length given during construction; returns the byte length if not.
   */
  maxByteLength: number;

  /**
   * Returns true if this ArrayBuffer can be resized.
   */
  resizable: boolean;

  /**
   * Resizes the ArrayBuffer to the specified size (in bytes).
   */
  resize(newByteLength?: number): void;

  /**
   * Returns a boolean indicating whether or not this buffer has been detached (transferred).
   */
  detached: boolean;

  /**
   * Creates a new ArrayBuffer with the same byte content as this buffer, then detaches this buffer.
   */
  transfer(newByteLength?: number): ArrayBuffer;

  /**
   * Creates a new non-resizable ArrayBuffer with the same byte content as this buffer, then detaches this buffer.
   */
  transferToFixedLength(newByteLength?: number): ArrayBuffer;

  /**
   * Construct an instance with `new ArrayBuffer(byteLength, options)`.
   */
  constructor(byteLength: number, options?: { maxByteLength?: number; });

  /**
   * Read-only. The length of the ArrayBuffer (in bytes).
   */
  byteLength: number;

  /**
   * Returns a section of an ArrayBuffer.
   */
  slice(begin?: number, end?: number): ArrayBuffer;

  /**
   * Prototype providing shared instance members of `ArrayBuffer`. Changes can affect existing instances.
   */
  static prototype: ArrayBuffer;

  /**
   * Construct an instance with `new ArrayBuffer(byteLength)`.
   *
   * Represents a raw buffer of binary data, which is used to store data for the different typed arrays. ArrayBuffers cannot be read from or written to directly, but can be passed to a typed array or DataView Object to interpret the raw buffer as needed.
   */
  constructor(byteLength: number);

  /**
   * Is view on `ArrayBuffer`. Returns `arg is ArrayBufferView`.
   */
  static isView(arg: any): arg is ArrayBufferView;
}
