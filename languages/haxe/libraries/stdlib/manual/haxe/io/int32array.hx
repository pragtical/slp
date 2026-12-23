import haxe.io.Int32Array;

/** Import `haxe.io.Int32Array` to access its members. */
class Int32Array {

  /** Use `Int32Array.BYTES_PER_ELEMENT:Int = 4` in the `haxe.io.Int32Array` API. */
  static var BYTES_PER_ELEMENT: Int = 4

  /** Use `Int32Array.length:Int` in the `haxe.io.Int32Array` API. */
  static var length: Int

  /** Use `Int32Array.view:ArrayBufferView` in the `haxe.io.Int32Array` API. */
  static var view: ArrayBufferView

  /** Use `Int32Array.fromArray(a:Array<Int>, pos:Int = 0, ?length:Int):Int32Array` in the `haxe.io.Int32Array` API. */
  static function fromArray(a:Array<Int>, pos:Int = 0, ?length:Int): Int32Array

  /** Use `Int32Array.fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int):Int32Array` in the `haxe.io.Int32Array` API. */
  static function fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int): Int32Array

  /** Use `Int32Array.fromData(d:Int32ArrayData):Int32Array` in the `haxe.io.Int32Array` API. */
  static function fromData(d:Int32ArrayData): Int32Array

  /** Use `Int32Array.get(this:Int32ArrayData, index:Int):Int` in the `haxe.io.Int32Array` API. */
  static function get(this:Int32ArrayData, index:Int): Int

  /** Use `Int32Array.getData(this:Int32ArrayData):Int32ArrayData` in the `haxe.io.Int32Array` API. */
  static function getData(this:Int32ArrayData): Int32ArrayData

  /** Use `Int32Array.get_view(this:Int32ArrayData):ArrayBufferView` in the `haxe.io.Int32Array` API. */
  static function get_view(this:Int32ArrayData): ArrayBufferView

  /** Use `Int32Array.set(this:Int32ArrayData, index:Int, value:Int):Int` in the `haxe.io.Int32Array` API. */
  static function set(this:Int32ArrayData, index:Int, value:Int): Int

  /** Use `Int32Array.sub(this:Int32ArrayData, begin:Int, ?length:Int):Int32Array` in the `haxe.io.Int32Array` API. */
  static function sub(this:Int32ArrayData, begin:Int, ?length:Int): Int32Array

  /** Use `Int32Array.subarray(this:Int32ArrayData, ?begin:Int, ?end:Int):Int32Array` in the `haxe.io.Int32Array` API. */
  static function subarray(this:Int32ArrayData, ?begin:Int, ?end:Int): Int32Array

}
