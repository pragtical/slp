import haxe.io.ArrayBufferView.ArrayBufferViewImpl;

/** Import `haxe.io.ArrayBufferView.ArrayBufferViewImpl` to access its members. */
class ArrayBufferViewImpl {

  /** Use `ArrayBufferViewImpl.new(bytes:Bytes, pos:Int, length:Int)` in the `haxe.io.ArrayBufferView.ArrayBufferViewImpl` API. */
  function new(bytes:Bytes, pos:Int, length:Int): Void

  /** Use `ArrayBufferViewImpl.byteLength:Int` in the `haxe.io.ArrayBufferView.ArrayBufferViewImpl` API. */
  var byteLength: Int

  /** Use `ArrayBufferViewImpl.byteOffset:Int` in the `haxe.io.ArrayBufferView.ArrayBufferViewImpl` API. */
  var byteOffset: Int

  /** Use `ArrayBufferViewImpl.bytes:Bytes` in the `haxe.io.ArrayBufferView.ArrayBufferViewImpl` API. */
  var bytes: Bytes

  /** Use `ArrayBufferViewImpl.sub(begin:Int, ?length:Int):ArrayBufferViewImpl` in the `haxe.io.ArrayBufferView.ArrayBufferViewImpl` API. */
  function sub(begin:Int, ?length:Int): ArrayBufferViewImpl

  /** Use `ArrayBufferViewImpl.subarray(?begin:Int, ?end:Int):ArrayBufferViewImpl` in the `haxe.io.ArrayBufferView.ArrayBufferViewImpl` API. */
  function subarray(?begin:Int, ?end:Int): ArrayBufferViewImpl

}
