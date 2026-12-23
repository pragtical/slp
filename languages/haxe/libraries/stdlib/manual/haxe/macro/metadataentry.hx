import haxe.macro.Expr.MetadataEntry;

/** Represents a metadata entry in the AST. */
class MetadataEntry {

  /** Use `MetadataEntry.pos:Position` in the `haxe.macro.Expr.MetadataEntry` API. */
  var pos: Position

  /** Use `MetadataEntry.params:Null<Array<Expr>>` in the `haxe.macro.Expr.MetadataEntry` API. */
  var params: Null<Array<Expr>>

  /** Use `MetadataEntry.name:String` in the `haxe.macro.Expr.MetadataEntry` API. */
  var name: String

}
