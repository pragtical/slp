import haxe.macro.Expr.TypePath;

/** Represents a type path in the AST. */
class TypePath {

  /** Use `TypePath.sub:Null<String>` in the `haxe.macro.Expr.TypePath` API. */
  var sub: Null<String>

  /** Use `TypePath.params:Null<Array<TypeParam>>` in the `haxe.macro.Expr.TypePath` API. */
  var params: Null<Array<TypeParam>>

  /** Use `TypePath.pack:Array<String>` in the `haxe.macro.Expr.TypePath` API. */
  var pack: Array<String>

  /** Use `TypePath.name:String` in the `haxe.macro.Expr.TypePath` API. */
  var name: String

}
