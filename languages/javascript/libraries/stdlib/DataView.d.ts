/**
 * Data view interface. Members include `getBigInt64`, `getBigUint64`, `setBigInt64` and `setBigUint64`.
 */
declare class DataView {

  /**
   * Gets the BigInt64 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getBigInt64(byteOffset: number, littleEndian?: boolean): bigint;

  /**
   * Gets the BigUint64 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getBigUint64(byteOffset: number, littleEndian?: boolean): bigint;

  /**
   * Stores a BigInt64 value at the specified byte offset from the start of the view.
   */
  setBigInt64(byteOffset: number, value: bigint, littleEndian?: boolean): void;

  /**
   * Stores a BigUint64 value at the specified byte offset from the start of the view.
   */
  setBigUint64(byteOffset: number, value: bigint, littleEndian?: boolean): void;

  /**
   * Gets the Float16 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getFloat16(byteOffset: number, littleEndian?: boolean): number;

  /**
   * Stores an Float16 value at the specified byte offset from the start of the view.
   */
  setFloat16(byteOffset: number, value: number, littleEndian?: boolean): void;

  /**
   * Required buffer for `DataView`. Supply the field as `buffer: TArrayBuffer`.
   */
  buffer: TArrayBuffer;

  /**
   * Required byte length for `DataView`. Supply the field as `byteLength: number`.
   */
  byteLength: number;

  /**
   * Required byte offset for `DataView`. Supply the field as `byteOffset: number`.
   */
  byteOffset: number;

  /**
   * Gets the Float32 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getFloat32(byteOffset: number, littleEndian?: boolean): number;

  /**
   * Gets the Float64 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getFloat64(byteOffset: number, littleEndian?: boolean): number;

  /**
   * Gets the Int8 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getInt8(byteOffset: number): number;

  /**
   * Gets the Int16 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getInt16(byteOffset: number, littleEndian?: boolean): number;

  /**
   * Gets the Int32 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getInt32(byteOffset: number, littleEndian?: boolean): number;

  /**
   * Gets the Uint8 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getUint8(byteOffset: number): number;

  /**
   * Gets the Uint16 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getUint16(byteOffset: number, littleEndian?: boolean): number;

  /**
   * Gets the Uint32 value at the specified byte offset from the start of the view. There is no alignment constraint; multi-byte values may be fetched from any offset.
   */
  getUint32(byteOffset: number, littleEndian?: boolean): number;

  /**
   * Stores an Float32 value at the specified byte offset from the start of the view.
   */
  setFloat32(byteOffset: number, value: number, littleEndian?: boolean): void;

  /**
   * Stores an Float64 value at the specified byte offset from the start of the view.
   */
  setFloat64(byteOffset: number, value: number, littleEndian?: boolean): void;

  /**
   * Stores an Int8 value at the specified byte offset from the start of the view.
   */
  setInt8(byteOffset: number, value: number): void;

  /**
   * Stores an Int16 value at the specified byte offset from the start of the view.
   */
  setInt16(byteOffset: number, value: number, littleEndian?: boolean): void;

  /**
   * Stores an Int32 value at the specified byte offset from the start of the view.
   */
  setInt32(byteOffset: number, value: number, littleEndian?: boolean): void;

  /**
   * Stores an Uint8 value at the specified byte offset from the start of the view.
   */
  setUint8(byteOffset: number, value: number): void;

  /**
   * Stores an Uint16 value at the specified byte offset from the start of the view.
   */
  setUint16(byteOffset: number, value: number, littleEndian?: boolean): void;

  /**
   * Stores an Uint32 value at the specified byte offset from the start of the view.
   */
  setUint32(byteOffset: number, value: number, littleEndian?: boolean): void;

  /**
   * Prototype providing shared instance members of `DataView`. Changes can affect existing instances.
   */
  static prototype: DataView<ArrayBufferLike>;

  /**
   * Construct an instance with `new DataView(buffer, byteOffset, byteLength)`.
   */
  constructor(buffer: TArrayBuffer, byteOffset?: number, byteLength?: number);
}
