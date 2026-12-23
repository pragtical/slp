import haxe.io.Float32Array;

/** Import `haxe.io.Float32Array` to access its members. */
class Float32Array {

  /** Use `Float32Array.BYTES_PER_ELEMENT:Int = 4` in the `haxe.io.Float32Array` API. */
  static var BYTES_PER_ELEMENT: Int = 4

  /** Use `Float32Array.length:Int` in the `haxe.io.Float32Array` API. */
  static var length: Int

  /** Use `Float32Array.view:ArrayBufferView` in the `haxe.io.Float32Array` API. */
  static var view: ArrayBufferView

  /** Use `Float32Array.fromArray(a:Array<Float>, pos:Int = 0, ?length:Int):Float32Array` in the `haxe.io.Float32Array` API. */
  static function fromArray(a:Array<Float>, pos:Int = 0, ?length:Int): Float32Array

  /** Use `Float32Array.fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int):Float32Array` in the `haxe.io.Float32Array` API. */
  static function fromBytes(bytes:Bytes, bytePos:Int = 0, ?length:Int): Float32Array

  /** Use `Float32Array.fromData(d:Float32ArrayData):Float32Array` in the `haxe.io.Float32Array` API. */
  static function fromData(d:Float32ArrayData): Float32Array

  /** Use `Float32Array.get(this:Float32ArrayData, index:Int):Float` in the `haxe.io.Float32Array` API. */
  static function get(this:Float32ArrayData, index:Int): Float

  /** Use `Float32Array.getData(this:Float32ArrayData):Float32ArrayData` in the `haxe.io.Float32Array` API. */
  static function getData(this:Float32ArrayData): Float32ArrayData

  /** Use `Float32Array.get_view(this:Float32ArrayData):ArrayBufferView` in the `haxe.io.Float32Array` API. */
  static function get_view(this:Float32ArrayData): ArrayBufferView

  /** Use `Float32Array.set(this:Float32ArrayData, index:Int, value:Float):Float` in the `haxe.io.Float32Array` API. */
  static function set(this:Float32ArrayData, index:Int, value:Float): Float

  /** Use `Float32Array.sub(this:Float32ArrayData, begin:Int, ?length:Int):Float32Array` in the `haxe.io.Float32Array` API. */
  static function sub(this:Float32ArrayData, begin:Int, ?length:Int): Float32Array

  /** Use `Float32Array.subarray(this:Float32ArrayData, ?begin:Int, ?end:Int):Float32Array` in the `haxe.io.Float32Array` API. */
  static function subarray(this:Float32ArrayData, ?begin:Int, ?end:Int): Float32Array

}
