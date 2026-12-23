import haxe.zip.Entry;

/** Import `haxe.zip.Entry` to access its members. */
class Entry {

  /** Use `Entry.fileTime:Date` in the `haxe.zip.Entry` API. */
  var fileTime: Date

  /** Use `Entry.fileSize:Int` in the `haxe.zip.Entry` API. */
  var fileSize: Int

  /** Use `Entry.fileName:String` in the `haxe.zip.Entry` API. */
  var fileName: String

  /** Use `Entry.extraFields:Null<List<ExtraField>>` in the `haxe.zip.Entry` API. */
  var extraFields: Null<List<ExtraField>>

  /** Use `Entry.dataSize:Int` in the `haxe.zip.Entry` API. */
  var dataSize: Int

  /** Use `Entry.data:Null<Bytes>` in the `haxe.zip.Entry` API. */
  var data: Null<Bytes>

  /** Use `Entry.crc32:Null<Int>` in the `haxe.zip.Entry` API. */
  var crc32: Null<Int>

  /** Use `Entry.compressed:Bool` in the `haxe.zip.Entry` API. */
  var compressed: Bool

}
