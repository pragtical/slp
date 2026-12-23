import haxe.io.Output;
/** An Output is an abstract write. A specific output implementation will only have to override the `writeByte` and maybe the `write`, `flush` and `close` methods. See `File.write` and `String.write` for two ways of creating an Output. */
class Output {

  /** Endianness (word byte order) used when writing numbers. */
  var bigEndian: Bool

  /** Write one byte. */
  function writeByte(c:Int): Void

  /** Write `len` bytes from `s` starting by position specified by `pos`. */
  function writeBytes(s:Bytes, pos:Int, len:Int): Int

  /** Write all bytes stored in `s`. */
  function write(s:Bytes): Void
}
