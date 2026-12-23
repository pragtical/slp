import haxe.io.Output;

/** An Output is an abstract write. A specific output implementation will only have to override the writeByte and maybe the write, flush and close methods. See File.write and String.write for two ways of creating an Output. */
class Output {

  /** Endianness (word byte order) used when writing numbers. */
  var bigEndian: Bool

  /** Close the output. */
  function close(): Void

  /** Flush any buffered data. */
  function flush(): Void

  /** Inform that we are about to write at least nbytes bytes. */
  function prepare(nbytes:Int): Void

  /** Write all bytes stored in s. */
  function write(s:Bytes): Void

  /** Write one byte. */
  function writeByte(c:Int): Void

  /** Write len bytes from s starting by position specified by pos. */
  function writeBytes(s:Bytes, pos:Int, len:Int): Int

  /** Write x as 64-bit double-precision floating point number. */
  function writeDouble(x:Float): Void

  /** Write x as 32-bit floating point number. */
  function writeFloat(x:Float): Void

  /** Write len bytes from s starting by position specified by pos. */
  function writeFullBytes(s:Bytes, pos:Int, len:Int): Void

  /** Read all available data from i and write it. */
  function writeInput(i:Input, ?bufsize:Int): Void

  /** Write x as 16-bit signed integer. */
  function writeInt16(x:Int): Void

  /** Write x as 24-bit signed integer. */
  function writeInt24(x:Int): Void

  /** Write x as 32-bit signed integer. */
  function writeInt32(x:Int): Void

  /** Write x as 8-bit signed integer. */
  function writeInt8(x:Int): Void

  /** Write s string. */
  function writeString(s:String, ?encoding:Encoding): Void

  /** Write x as 16-bit unsigned integer. */
  function writeUInt16(x:Int): Void

  /** Write x as 24-bit unsigned integer. */
  function writeUInt24(x:Int): Void

}
