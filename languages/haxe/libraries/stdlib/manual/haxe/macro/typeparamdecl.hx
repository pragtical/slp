import haxe.macro.Expr.TypeParamDecl;

/** Represents a type parameter declaration in the AST. */
class TypeParamDecl {

  /** Use `TypeParamDecl.params:Null<Array<TypeParamDecl>>` in the `haxe.macro.Expr.TypeParamDecl` API. */
  var params: Null<Array<TypeParamDecl>>

  /** Use `TypeParamDecl.name:String` in the `haxe.macro.Expr.TypeParamDecl` API. */
  var name: String

  /** Use `TypeParamDecl.meta:Null<Metadata>` in the `haxe.macro.Expr.TypeParamDecl` API. */
  var meta: Null<Metadata>

  /** Use `TypeParamDecl.defaultType:Null<ComplexType>` in the `haxe.macro.Expr.TypeParamDecl` API. */
  var defaultType: Null<ComplexType>

  /** Use `TypeParamDecl.constraints:Null<Array<ComplexType>>` in the `haxe.macro.Expr.TypeParamDecl` API. */
  var constraints: Null<Array<ComplexType>>

}
