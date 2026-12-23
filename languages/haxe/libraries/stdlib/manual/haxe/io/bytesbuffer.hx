import haxe.io.BytesBuffer;

/** Import `haxe.io.BytesBuffer` to access its members. */
class BytesBuffer {

  /** Use `BytesBuffer.new()` in the `haxe.io.BytesBuffer` API. */
  function new(): Void

  /** The length of the buffer in bytes. */
  var length: Int

  /** Use `BytesBuffer.add(src:Bytes):Void` in the `haxe.io.BytesBuffer` API. */
  function add(src:Bytes): Void

  /** Use `BytesBuffer.addByte(byte:Int):Void` in the `haxe.io.BytesBuffer` API. */
  function addByte(byte:Int): Void

  /** Use `BytesBuffer.addBytes(src:Bytes, pos:Int, len:Int):Void` in the `haxe.io.BytesBuffer` API. */
  function addBytes(src:Bytes, pos:Int, len:Int): Void

  /** Use `BytesBuffer.addDouble(v:Float):Void` in the `haxe.io.BytesBuffer` API. */
  function addDouble(v:Float): Void

  /** Use `BytesBuffer.addFloat(v:Float):Void` in the `haxe.io.BytesBuffer` API. */
  function addFloat(v:Float): Void

  /** Use `BytesBuffer.addInt32(v:Int):Void` in the `haxe.io.BytesBuffer` API. */
  function addInt32(v:Int): Void

  /** Use `BytesBuffer.addInt64(v:Int64):Void` in the `haxe.io.BytesBuffer` API. */
  function addInt64(v:Int64): Void

  /** Use `BytesBuffer.addString(v:String, ?encoding:Encoding):Void` in the `haxe.io.BytesBuffer` API. */
  function addString(v:String, ?encoding:Encoding): Void

  /** Returns either a copy or a reference of the current bytes. Once called, the buffer should no longer be used. */
  function getBytes(): Bytes

}
