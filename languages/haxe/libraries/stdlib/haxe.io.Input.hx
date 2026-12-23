import haxe.io.Input;
/** An Input is an abstract reader. See other classes in the `haxe.io` package for several possible implementations. */
class Input {

  /** Endianness (word byte order) used when reading numbers. */
  var bigEndian: Bool

  /** Read and return one byte. */
  function readByte(): Int

  /** Read `len` bytes and write them into `s` to the position specified by `pos`. */
  function readBytes(s:Bytes, pos:Int, len:Int): Int

  /** Close the input source. */
  function close(): Void

  /** Read and return all available data. */
  function readAll(?bufsize:Int): Bytes

  /** Read `len` bytes and write them into `s` to the position specified by `pos`. */
  function readFullBytes(s:Bytes, pos:Int, len:Int): Void

  /** Read and return `nbytes` bytes. */
  function read(nbytes:Int): Bytes

  /** Read a string until a character code specified by `end` is occurred. */
  function readUntil(end:Int): String

  /** Read a line of text separated by CR and/or LF bytes. */
  function readLine(): String

  /** Read a 32-bit floating point number. */
  function readFloat(): Float

  /** Read a 64-bit double-precision floating point number. */
  function readDouble(): Float

  /** Read a 8-bit signed integer. */
  function readInt8(): Int

  /** Read a 16-bit signed integer. */
  function readInt16(): Int

  /** Read a 16-bit unsigned integer. */
  function readUInt16(): Int

  /** Read a 24-bit signed integer. */
  function readInt24(): Int

  /** Read a 24-bit unsigned integer. */
  function readUInt24(): Int

  /** Read a 32-bit signed integer. */
  function readInt32(): Int32

  /** Read and `len` bytes as a string. */
  function readString(len:Int, ?encoding:Encoding): String
}
