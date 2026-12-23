import haxe.io.BufferInput;

/** Import `haxe.io.BufferInput` to access its members. */
class BufferInput {

  /** Use `BufferInput.new(i:Input, buf:Bytes, pos:Int = 0, available:Int = 0)` in the `haxe.io.BufferInput` API. */
  function new(i:Input, buf:Bytes, pos:Int = 0, available:Int = 0): Void

  /** Use `BufferInput.available:Int` in the `haxe.io.BufferInput` API. */
  var available: Int

  /** Use `BufferInput.buf:Bytes` in the `haxe.io.BufferInput` API. */
  var buf: Bytes

  /** Use `BufferInput.i:Input` in the `haxe.io.BufferInput` API. */
  var i: Input

  /** Use `BufferInput.pos:Int` in the `haxe.io.BufferInput` API. */
  var pos: Int

  /** Use `BufferInput.refill():Void` in the `haxe.io.BufferInput` API. */
  function refill(): Void

}
