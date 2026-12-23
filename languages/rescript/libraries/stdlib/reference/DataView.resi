/** Use `DataView` from the ReScript standard library. */
module DataView: {

  /** `fromBuffer(buffer)` creates a DataView for the entire ArrayBuffer. */
  let fromBuffer: (Stdlib_ArrayBuffer.t, ~byteOffset: int=?, ~length: int=?) => t =

  /** `buffer(dataView)` returns the underlying ArrayBuffer referenced by this DataView. */
  let buffer: (t) => Stdlib_ArrayBuffer.t

  /** `byteLength(dataView)` returns the length (in bytes) of this DataView. */
  let byteLength: (t) => int

  /** `byteOffset(dataView)` returns the byte offset of this DataView from the start of its ArrayBuffer. */
  let byteOffset: (t) => int

  /** `getInt8(dataView, offset)` reads an 8-bit signed integer at the specified byte offset. */
  let getInt8: (t, int) => int

  /** `getUint8(dataView, offset)` reads an 8-bit unsigned integer at the specified byte offset. */
  let getUint8: (t, int) => int

  /** `getInt16(dataView, offset, ~littleEndian=?)` reads a 16-bit signed integer at the specified byte offset, with optional endianness. */
  let getInt16: (t, int, ~littleEndian: bool=?) => int

  /** `getUint16(dataView, offset, ~littleEndian=?)` reads a 16-bit unsigned integer at the specified byte offset, with optional endianness. */
  let getUint16: (t, int, ~littleEndian: bool=?) => int

  /** `getInt32(dataView, offset, ~littleEndian=?)` reads a 32-bit signed integer at the specified byte offset, with optional endianness. */
  let getInt32: (t, int, ~littleEndian: bool=?) => int

  /** `getUint32(dataView, offset, ~littleEndian=?)` reads a 32-bit unsigned integer at the specified byte offset, with optional endianness. */
  let getUint32: (t, int, ~littleEndian: bool=?) => int

  /** `getFloat16(dataView, offset, ~littleEndian=?)` reads a 16-bit floating point number (if supported) at the specified byte offset, with optional endianness. */
  let getFloat16: (t, int, ~littleEndian: bool=?) => float

  /** `getFloat32(dataView, offset, ~littleEndian=?)` reads a 32-bit floating point number at the specified byte offset, with optional endianness. */
  let getFloat32: (t, int, ~littleEndian: bool=?) => float

  /** `getFloat64(dataView, offset, ~littleEndian=?)` reads a 64-bit floating point number at the specified byte offset, with optional endianness. */
  let getFloat64: (t, int, ~littleEndian: bool=?) => float

  /** `getBigInt64(dataView, offset, ~littleEndian=?)` reads a 64-bit signed integer (BigInt) at the specified byte offset, with optional endianness. */
  let getBigInt64: (t, int, ~littleEndian: bool=?) => bigint

  /** `getBigUint64(dataView, offset, ~littleEndian=?)` reads a 64-bit unsigned integer (BigInt) at the specified byte offset, with optional endianness. */
  let getBigUint64: (t, int, ~littleEndian: bool=?) => bigint

  /** `setInt8(dataView, offset, value)` writes an 8-bit signed integer at the specified byte offset. */
  let setInt8: (t, int, int) => unit

  /** `setUint8(dataView, offset, value)` writes an 8-bit unsigned integer at the specified byte offset. */
  let setUint8: (t, int, int) => unit

  /** `setInt16(dataView, offset, value, ~littleEndian=?)` writes a 16-bit signed integer at the specified byte offset, with optional endianness. */
  let setInt16: (t, int, int, ~littleEndian: bool=?) => unit

  /** `setUint16(dataView, offset, value, ~littleEndian=?)` writes a 16-bit unsigned integer at the specified byte offset, with optional endianness. */
  let setUint16: (t, int, int, ~littleEndian: bool=?) => unit

  /** `setInt32(dataView, offset, value, ~littleEndian=?)` writes a 32-bit signed integer at the specified byte offset, with optional endianness. */
  let setInt32: (t, int, int, ~littleEndian: bool=?) => unit

  /** `setUint32(dataView, offset, value, ~littleEndian=?)` writes a 32-bit unsigned integer at the specified byte offset, with optional endianness. */
  let setUint32: (t, int, int, ~littleEndian: bool=?) => unit

  /** `setFloat16(dataView, offset, value, ~littleEndian=?)` writes a 16-bit floating point number (if supported) at the specified byte offset, with optional endianness. */
  let setFloat16: (t, int, float, ~littleEndian: bool=?) => unit

  /** `setFloat32(dataView, offset, value, ~littleEndian=?)` writes a 32-bit floating point number at the specified byte offset, with optional endianness. */
  let setFloat32: (t, int, float, ~littleEndian: bool=?) => unit

  /** `setFloat64(dataView, offset, value, ~littleEndian=?)` writes a 64-bit floating point number at the specified byte offset, with optional endianness. */
  let setFloat64: (t, int, float, ~littleEndian: bool=?) => unit

  /** `setBigInt64(dataView, offset, value, ~littleEndian=?)` writes a 64-bit signed integer (BigInt) at the specified byte offset, with optional endianness. */
  let setBigInt64: (t, int, bigint, ~littleEndian: bool=?) => unit

  /** `setBigUint64(dataView, offset, value, ~littleEndian=?)` writes a 64-bit unsigned integer (BigInt) at the specified byte offset, with optional endianness. */
  let setBigUint64: (t, int, bigint, ~littleEndian: bool=?) => unit

  /** `ignore(dataView)` ignores the provided DataView and returns unit. */
  let ignore: (t) => unit

}
