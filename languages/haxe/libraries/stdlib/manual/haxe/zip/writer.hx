import haxe.zip.Writer;

/** Import `haxe.zip.Writer` to access its members. */
class Writer {

  /** Use `Writer.new(o:Output)` in the `haxe.zip.Writer` API. */
  function new(o:Output): Void

  /** Use `Writer.write(files:List<Entry>):Void` in the `haxe.zip.Writer` API. */
  function write(files:List<Entry>): Void

  /** Use `Writer.writeCDR():Void` in the `haxe.zip.Writer` API. */
  function writeCDR(): Void

  /** Use `Writer.writeEntryHeader(f:Entry):Void` in the `haxe.zip.Writer` API. */
  function writeEntryHeader(f:Entry): Void

}
