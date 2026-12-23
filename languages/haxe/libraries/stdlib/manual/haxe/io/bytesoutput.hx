import haxe.io.BytesOutput;

/** Import `haxe.io.BytesOutput` to access its members. */
class BytesOutput {

  /** Use `BytesOutput.new()` in the `haxe.io.BytesOutput` API. */
  function new(): Void

  /** The length of the stream in bytes. */
  var length: Int

  /** Returns the Bytes of this output. */
  function getBytes(): Bytes

}
