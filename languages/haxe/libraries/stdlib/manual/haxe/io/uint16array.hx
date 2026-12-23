import haxe.io.UInt16Array;

/** Import `haxe.io.UInt16Array` to access its members. */
class UInt16Array {

  /** Use `UInt16Array.BYTES_PER_ELEMENT:Int = 2` in the `haxe.io.UInt16Array` API. */
  static var BYTES_PER_ELEMENT: Int = 2

  /** Use `UInt16Array.length:Int` in the `haxe.io.UInt16Array` API. */
  static var length: Int

  /** Use `UInt16Array.view:ArrayBufferView` in the `haxe.io.UInt16Array` API. */
  static var view: ArrayBufferView

  /** Use `UInt16Array.fromArray(a:Array<Int>, pos:Int = 0, ?length:Int):UInt16Array` in the `haxe.io.UInt16Array` API. */
  static function fromArray(a:Array<Int>, pos:Int = 0, ?length:Int): UInt16Array

  /** Use `UInt16Array.fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int):UInt16Array` in the `haxe.io.UInt16Array` API. */
  static function fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int): UInt16Array

  /** Use `UInt16Array.fromData(d:UInt16ArrayData):UInt16Array` in the `haxe.io.UInt16Array` API. */
  static function fromData(d:UInt16ArrayData): UInt16Array

  /** Use `UInt16Array.get(this:UInt16ArrayData, index:Int):Int` in the `haxe.io.UInt16Array` API. */
  static function get(this:UInt16ArrayData, index:Int): Int

  /** Use `UInt16Array.getData(this:UInt16ArrayData):UInt16ArrayData` in the `haxe.io.UInt16Array` API. */
  static function getData(this:UInt16ArrayData): UInt16ArrayData

  /** Use `UInt16Array.get_view(this:UInt16ArrayData):ArrayBufferView` in the `haxe.io.UInt16Array` API. */
  static function get_view(this:UInt16ArrayData): ArrayBufferView

  /** Use `UInt16Array.set(this:UInt16ArrayData, index:Int, value:Int):Int` in the `haxe.io.UInt16Array` API. */
  static function set(this:UInt16ArrayData, index:Int, value:Int): Int

  /** Use `UInt16Array.sub(this:UInt16ArrayData, begin:Int, ?length:Int):UInt16Array` in the `haxe.io.UInt16Array` API. */
  static function sub(this:UInt16ArrayData, begin:Int, ?length:Int): UInt16Array

  /** Use `UInt16Array.subarray(this:UInt16ArrayData, ?begin:Int, ?end:Int):UInt16Array` in the `haxe.io.UInt16Array` API. */
  static function subarray(this:UInt16ArrayData, ?begin:Int, ?end:Int): UInt16Array

}
