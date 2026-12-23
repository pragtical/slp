import haxe.macro.Expr.Field;

/** Represents a field in the AST. */
class Field {

  /** Use `Field.pos:Position` in the `haxe.macro.Expr.Field` API. */
  var pos: Position

  /** Use `Field.name:String` in the `haxe.macro.Expr.Field` API. */
  var name: String

  /** Use `Field.meta:Null<Metadata>` in the `haxe.macro.Expr.Field` API. */
  var meta: Null<Metadata>

  /** Use `Field.kind:FieldType` in the `haxe.macro.Expr.Field` API. */
  var kind: FieldType

  /** Use `Field.doc:Null<String>` in the `haxe.macro.Expr.Field` API. */
  var doc: Null<String>

  /** Use `Field.access:Null<Array<Access>>` in the `haxe.macro.Expr.Field` API. */
  var access: Null<Array<Access>>

}
