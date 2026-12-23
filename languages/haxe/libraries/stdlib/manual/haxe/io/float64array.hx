import haxe.io.Float64Array;

/** Import `haxe.io.Float64Array` to access its members. */
class Float64Array {

  /** Use `Float64Array.BYTES_PER_ELEMENT:Int = 8` in the `haxe.io.Float64Array` API. */
  static var BYTES_PER_ELEMENT: Int = 8

  /** Use `Float64Array.length:Int` in the `haxe.io.Float64Array` API. */
  static var length: Int

  /** Use `Float64Array.view:ArrayBufferView` in the `haxe.io.Float64Array` API. */
  static var view: ArrayBufferView

  /** Use `Float64Array.fromArray(a:Array<Float>, pos:Int = 0, ?length:Int):Float64Array` in the `haxe.io.Float64Array` API. */
  static function fromArray(a:Array<Float>, pos:Int = 0, ?length:Int): Float64Array

  /** Use `Float64Array.fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int):Float64Array` in the `haxe.io.Float64Array` API. */
  static function fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int): Float64Array

  /** Use `Float64Array.fromData(d:Float64ArrayData):Float64Array` in the `haxe.io.Float64Array` API. */
  static function fromData(d:Float64ArrayData): Float64Array

  /** Use `Float64Array.get(this:Float64ArrayData, index:Int):Float` in the `haxe.io.Float64Array` API. */
  static function get(this:Float64ArrayData, index:Int): Float

  /** Use `Float64Array.getData(this:Float64ArrayData):Float64ArrayData` in the `haxe.io.Float64Array` API. */
  static function getData(this:Float64ArrayData): Float64ArrayData

  /** Use `Float64Array.get_view(this:Float64ArrayData):ArrayBufferView` in the `haxe.io.Float64Array` API. */
  static function get_view(this:Float64ArrayData): ArrayBufferView

  /** Use `Float64Array.set(this:Float64ArrayData, index:Int, value:Float):Float` in the `haxe.io.Float64Array` API. */
  static function set(this:Float64ArrayData, index:Int, value:Float): Float

  /** Use `Float64Array.sub(this:Float64ArrayData, begin:Int, ?length:Int):Float64Array` in the `haxe.io.Float64Array` API. */
  static function sub(this:Float64ArrayData, begin:Int, ?length:Int): Float64Array

  /** Use `Float64Array.subarray(this:Float64ArrayData, ?begin:Int, ?end:Int):Float64Array` in the `haxe.io.Float64Array` API. */
  static function subarray(this:Float64ArrayData, ?begin:Int, ?end:Int): Float64Array

}
