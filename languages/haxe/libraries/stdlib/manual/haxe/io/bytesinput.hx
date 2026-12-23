import haxe.io.BytesInput;

/** Import `haxe.io.BytesInput` to access its members. */
class BytesInput {

  /** Use `BytesInput.new(b:Bytes, ?pos:Int, ?len:Int)` in the `haxe.io.BytesInput` API. */
  function new(b:Bytes, ?pos:Int, ?len:Int): Void

  /** The length of the stream in bytes. */
  var length: Int

  /** The current position in the stream in bytes. */
  var position: Int

}
