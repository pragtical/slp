import haxe.io.UInt32Array;

/** Import `haxe.io.UInt32Array` to access its members. */
class UInt32Array {

  /** Use `UInt32Array.BYTES_PER_ELEMENT:Int = 4` in the `haxe.io.UInt32Array` API. */
  static var BYTES_PER_ELEMENT: Int = 4

  /** Use `UInt32Array.length:Int` in the `haxe.io.UInt32Array` API. */
  static var length: Int

  /** Use `UInt32Array.view:ArrayBufferView` in the `haxe.io.UInt32Array` API. */
  static var view: ArrayBufferView

  /** Use `UInt32Array.fromArray(a:Array<UInt>, pos:Int = 0, ?length:Int):UInt32Array` in the `haxe.io.UInt32Array` API. */
  static function fromArray(a:Array<UInt>, pos:Int = 0, ?length:Int): UInt32Array

  /** Use `UInt32Array.fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int):UInt32Array` in the `haxe.io.UInt32Array` API. */
  static function fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int): UInt32Array

  /** Use `UInt32Array.fromData(d:UInt32ArrayData):UInt32Array` in the `haxe.io.UInt32Array` API. */
  static function fromData(d:UInt32ArrayData): UInt32Array

  /** Use `UInt32Array.get(this:UInt32ArrayData, index:Int):UInt` in the `haxe.io.UInt32Array` API. */
  static function get(this:UInt32ArrayData, index:Int): UInt

  /** Use `UInt32Array.getData(this:UInt32ArrayData):UInt32ArrayData` in the `haxe.io.UInt32Array` API. */
  static function getData(this:UInt32ArrayData): UInt32ArrayData

  /** Use `UInt32Array.get_view(this:UInt32ArrayData):ArrayBufferView` in the `haxe.io.UInt32Array` API. */
  static function get_view(this:UInt32ArrayData): ArrayBufferView

  /** Use `UInt32Array.set(this:UInt32ArrayData, index:Int, value:UInt):UInt` in the `haxe.io.UInt32Array` API. */
  static function set(this:UInt32ArrayData, index:Int, value:UInt): UInt

  /** Use `UInt32Array.sub(this:UInt32ArrayData, begin:Int, ?length:Int):UInt32Array` in the `haxe.io.UInt32Array` API. */
  static function sub(this:UInt32ArrayData, begin:Int, ?length:Int): UInt32Array

  /** Use `UInt32Array.subarray(this:UInt32ArrayData, ?begin:Int, ?end:Int):UInt32Array` in the `haxe.io.UInt32Array` API. */
  static function subarray(this:UInt32ArrayData, ?begin:Int, ?end:Int): UInt32Array

}
