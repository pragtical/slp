import haxe.io.Bytes;
/** A fixed-size binary buffer. Allocate with Bytes.alloc or encode text with Bytes.ofString, then access bytes by zero-based index. */
class Bytes {

  /** Returns the byte at index `pos`. */
  function get(pos:Int): Int

  /** Stores the given byte `v` at the given position `pos`. */
  function set(pos:Int, v:Int): Void

  /** Copies `len` bytes from `src` into this instance. @param pos Zero-based location in `this` instance at which to start writing bytes. @param src Source `Bytes` instance from which to copy bytes. @param srcpos Zero-based location at `src` from which bytes will be copied. @param len Number of bytes to be copied. */
  function blit(pos:Int, src:Bytes, srcpos:Int, len:Int): Void

  /** Returns a new `Bytes` instance that contains a copy of `len` bytes of `this` instance, starting at index `pos`. */
  function sub(pos:Int, len:Int): Bytes

  /** Returns `0` if the bytes of `this` instance and the bytes of `other` are identical. */
  function compare(other:Bytes): Int

  /** Returns the 16-bit unsigned integer at the given position `pos` (in little-endian encoding). */
  function getUInt16(pos:Int): Int

  /** Stores the given 16-bit unsigned integer `v` at the given position `pos` (in little-endian encoding). */
  function setUInt16(pos:Int, v:Int): Void

  /** Returns the 32-bit integer at the given position `pos` (in little-endian encoding). */
  function getInt32(pos:Int): Int32

  /** Returns the 64-bit integer at the given position `pos` (in little-endian encoding). */
  function getInt64(pos:Int): Int64

  /** Stores the given 32-bit integer `v` at the given position `pos` (in little-endian encoding). */
  function setInt32(pos:Int, v:Int32): Void

  /** Stores the given 64-bit integer `v` at the given position `pos` (in little-endian encoding). */
  function setInt64(pos:Int, v:Int64): Void

  /** Returns the `len`-bytes long string stored at the given position `pos`, interpreted with the given `encoding` (UTF-8 by default). */
  function getString(pos:Int, len:Int, ?encoding:Encoding): String

  /** Returns a `String` representation of the bytes interpreted as UTF-8. */
  function toString(): String

  /** Returns a hexadecimal `String` representation of the bytes of `this` instance. */
  function toHex(): String

  /** Returns the bytes of `this` instance as `BytesData`. */
  function getData(): BytesData

  /** Returns a new `Bytes` instance with the given `length`. The values of the bytes are not initialized and may not be zero. */
  static function alloc(length:Int): Bytes

  /** Converts the given hexadecimal `String` to `Bytes`. `s` must be a string of even length consisting only of hexadecimal digits. For example: `"0FDA14058916052309"`. */
  static function ofHex(s:String): Bytes

  /** Reads the `pos`-th byte of the given `b` bytes, in the most efficient way possible. Behavior when reading outside of the available data is unspecified. */
  static function fastGet(b:BytesData, pos:Int): Int
}
