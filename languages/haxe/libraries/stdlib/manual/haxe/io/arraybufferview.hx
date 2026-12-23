import haxe.io.ArrayBufferView;

/** Import `haxe.io.ArrayBufferView` to access its members. */
class ArrayBufferView {

  /** Use `ArrayBufferView.buffer:Bytes` in the `haxe.io.ArrayBufferView` API. */
  static var buffer: Bytes

  /** Use `ArrayBufferView.byteLength:Int` in the `haxe.io.ArrayBufferView` API. */
  static var byteLength: Int

  /** Use `ArrayBufferView.byteOffset:Int` in the `haxe.io.ArrayBufferView` API. */
  static var byteOffset: Int

  /** Available on cs, lua, python, hl, macro, neko, java, flash, php, cpp */
  static function fromBytes(bytes:Bytes, pos:Int = 0, ?length:Int): ArrayBufferView

  /** Use `ArrayBufferView.fromData(a:ArrayBufferViewData):ArrayBufferView` in the `haxe.io.ArrayBufferView` API. */
  static function fromData(a:ArrayBufferViewData): ArrayBufferView

  /** Use `ArrayBufferView.getData(this:ArrayBufferViewData):ArrayBufferViewData` in the `haxe.io.ArrayBufferView` API. */
  static function getData(this:ArrayBufferViewData): ArrayBufferViewData

  /** Use `ArrayBufferView.sub(this:ArrayBufferViewData, begin:Int, ?length:Int):ArrayBufferView` in the `haxe.io.ArrayBufferView` API. */
  static function sub(this:ArrayBufferViewData, begin:Int, ?length:Int): ArrayBufferView

  /** Available on cs, lua, python, hl, macro, neko, java, flash, php, cpp */
  static function subarray(this:ArrayBufferViewData, ?begin:Int, ?end:Int): ArrayBufferView

}
