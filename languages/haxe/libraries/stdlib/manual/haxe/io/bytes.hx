import haxe.io.Bytes;

/** Import `haxe.io.Bytes` to access its members. */
class Bytes {

  /** Returns a new Bytes instance with the given length. The values of the bytes are not initialized and may not be zero. */
  static function alloc(length:Int): Bytes

  /** Reads the pos-th byte of the given b bytes, in the most efficient way possible. Behavior when reading outside of the available data is unspecified. */
  static function fastGet(b:BytesData, pos:Int): Int

  /** Returns the Bytes representation of the given BytesData. */
  static function ofData(b:BytesData): Bytes

  /** Converts the given hexadecimal String to Bytes. s must be a string of even length consisting only of hexadecimal digits. For example: "0FDA14058916052309". */
  static function ofHex(s:String): Bytes

  /** Returns the Bytes representation of the given String, using the specified encoding (UTF-8 by default). */
  static function ofString(s:String, ?encoding:Encoding): Bytes

  /** Available on macro */
  function new(length:Int, b:BytesData): Void

  /** Use `Bytes.length:Int` in the `haxe.io.Bytes` API. */
  var length: Int

  /** Copies len bytes from src into this instance. */
  function blit(pos:Int, src:Bytes, srcpos:Int, len:Int): Void

  /** Returns 0 if the bytes of this instance and the bytes of other are identical. */
  function compare(other:Bytes): Int

  /** Sets len consecutive bytes starting from index pos of this instance to value. */
  function fill(pos:Int, len:Int, value:Int): Void

  /** Returns the byte at index pos. */
  function get(pos:Int): Int

  /** Returns the bytes of this instance as BytesData. */
  function getData(): BytesData

  /** Returns the IEEE double-precision value at the given position pos (in little-endian encoding). Result is unspecified if pos is outside the bounds. */
  function getDouble(pos:Int): Float

  /** Returns the IEEE single-precision value at the given position pos (in little-endian encoding). Result is unspecified if pos is outside the bounds. */
  function getFloat(pos:Int): Float

  /** Returns the 32-bit integer at the given position pos (in little-endian encoding). */
  function getInt32(pos:Int): Int

  /** Returns the 64-bit integer at the given position pos (in little-endian encoding). */
  function getInt64(pos:Int): Int64

  /** Returns the len-bytes long string stored at the given position pos, interpreted with the given encoding (UTF-8 by default). */
  function getString(pos:Int, len:Int, ?encoding:Encoding): String

  /** Returns the 16-bit unsigned integer at the given position pos (in little-endian encoding). */
  function getUInt16(pos:Int): Int

  /** Stores the given byte v at the given position pos. */
  function set(pos:Int, v:Int): Void

  /** Stores the given IEEE double-precision value v at the given position pos in little-endian encoding. Result is unspecified if writing outside of bounds. */
  function setDouble(pos:Int, v:Float): Void

  /** Stores the given IEEE single-precision value v at the given position pos in little-endian encoding. Result is unspecified if writing outside of bounds. */
  function setFloat(pos:Int, v:Float): Void

  /** Stores the given 32-bit integer v at the given position pos (in little-endian encoding). */
  function setInt32(pos:Int, v:Int): Void

  /** Stores the given 64-bit integer v at the given position pos (in little-endian encoding). */
  function setInt64(pos:Int, v:Int64): Void

  /** Stores the given 16-bit unsigned integer v at the given position pos (in little-endian encoding). */
  function setUInt16(pos:Int, v:Int): Void

  /** Returns a new Bytes instance that contains a copy of len bytes of this instance, starting at index pos. */
  function sub(pos:Int, len:Int): Bytes

  /** Returns a hexadecimal String representation of the bytes of this instance. */
  function toHex(): String

  /** Returns a String representation of the bytes interpreted as UTF-8. */
  function toString(): String

}
