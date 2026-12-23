import haxe.io.UInt8Array;

/** Import `haxe.io.UInt8Array` to access its members. */
class UInt8Array {

  /** Use `UInt8Array.BYTES_PER_ELEMENT:Int = 1` in the `haxe.io.UInt8Array` API. */
  static var BYTES_PER_ELEMENT: Int = 1

  /** Use `UInt8Array.length:Int` in the `haxe.io.UInt8Array` API. */
  static var length: Int

  /** Use `UInt8Array.view:ArrayBufferView` in the `haxe.io.UInt8Array` API. */
  static var view: ArrayBufferView

  /** Use `UInt8Array.fromArray(a:Array<Int>, pos:Int = 0, ?length:Int):UInt8Array` in the `haxe.io.UInt8Array` API. */
  static function fromArray(a:Array<Int>, pos:Int = 0, ?length:Int): UInt8Array

  /** Use `UInt8Array.fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int):UInt8Array` in the `haxe.io.UInt8Array` API. */
  static function fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int): UInt8Array

  /** Use `UInt8Array.fromData(d:UInt8ArrayData):UInt8Array` in the `haxe.io.UInt8Array` API. */
  static function fromData(d:UInt8ArrayData): UInt8Array

  /** Use `UInt8Array.get(this:UInt8ArrayData, index:Int):Int` in the `haxe.io.UInt8Array` API. */
  static function get(this:UInt8ArrayData, index:Int): Int

  /** Use `UInt8Array.getData(this:UInt8ArrayData):UInt8ArrayData` in the `haxe.io.UInt8Array` API. */
  static function getData(this:UInt8ArrayData): UInt8ArrayData

  /** Use `UInt8Array.get_view(this:UInt8ArrayData):ArrayBufferView` in the `haxe.io.UInt8Array` API. */
  static function get_view(this:UInt8ArrayData): ArrayBufferView

  /** Use `UInt8Array.set(this:UInt8ArrayData, index:Int, value:Int):Int` in the `haxe.io.UInt8Array` API. */
  static function set(this:UInt8ArrayData, index:Int, value:Int): Int

  /** Use `UInt8Array.sub(this:UInt8ArrayData, begin:Int, ?length:Int):UInt8Array` in the `haxe.io.UInt8Array` API. */
  static function sub(this:UInt8ArrayData, begin:Int, ?length:Int): UInt8Array

  /** Use `UInt8Array.subarray(this:UInt8ArrayData, ?begin:Int, ?end:Int):UInt8Array` in the `haxe.io.UInt8Array` API. */
  static function subarray(this:UInt8ArrayData, ?begin:Int, ?end:Int): UInt8Array

}
