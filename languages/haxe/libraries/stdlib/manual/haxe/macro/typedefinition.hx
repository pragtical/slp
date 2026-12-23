import haxe.macro.Expr.TypeDefinition;

/** Represents a type definition. */
class TypeDefinition {

  /** Use `TypeDefinition.pos:Position` in the `haxe.macro.Expr.TypeDefinition` API. */
  var pos: Position

  /** Use `TypeDefinition.params:Null<Array<TypeParamDecl>>` in the `haxe.macro.Expr.TypeDefinition` API. */
  var params: Null<Array<TypeParamDecl>>

  /** Use `TypeDefinition.pack:Array<String>` in the `haxe.macro.Expr.TypeDefinition` API. */
  var pack: Array<String>

  /** Use `TypeDefinition.name:String` in the `haxe.macro.Expr.TypeDefinition` API. */
  var name: String

  /** Use `TypeDefinition.meta:Null<Metadata>` in the `haxe.macro.Expr.TypeDefinition` API. */
  var meta: Null<Metadata>

  /** Use `TypeDefinition.kind:TypeDefKind` in the `haxe.macro.Expr.TypeDefinition` API. */
  var kind: TypeDefKind

  /** Use `TypeDefinition.isExtern:Null<Bool>` in the `haxe.macro.Expr.TypeDefinition` API. */
  var isExtern: Null<Bool>

  /** Use `TypeDefinition.fields:Array<Field>` in the `haxe.macro.Expr.TypeDefinition` API. */
  var fields: Array<Field>

  /** Use `TypeDefinition.doc:Null<String>` in the `haxe.macro.Expr.TypeDefinition` API. */
  var doc: Null<String>

}
