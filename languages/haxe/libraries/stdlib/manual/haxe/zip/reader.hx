import haxe.zip.Reader;

/** Import `haxe.zip.Reader` to access its members. */
class Reader {

  /** Use `Reader.readZip(i:Input):List<Entry>` in the `haxe.zip.Reader` API. */
  static function readZip(i:Input): List<Entry>

  /** Use `Reader.unzip(f:Entry):Null<Bytes>` in the `haxe.zip.Reader` API. */
  static function unzip(f:Entry): Null<Bytes>

  /** Use `Reader.new(i:Input)` in the `haxe.zip.Reader` API. */
  function new(i:Input): Void

  /** Use `Reader.read():List<Entry>` in the `haxe.zip.Reader` API. */
  function read(): List<Entry>

  /** Use `Reader.readEntryHeader():Entry` in the `haxe.zip.Reader` API. */
  function readEntryHeader(): Entry

}
