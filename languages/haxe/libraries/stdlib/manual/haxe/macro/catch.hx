import haxe.macro.Expr.Catch;

/** Represents a catch in the AST. */
class Catch {

  /** Use `Catch.type:Null<ComplexType>` in the `haxe.macro.Expr.Catch` API. */
  var type: Null<ComplexType>

  /** Use `Catch.name:String` in the `haxe.macro.Expr.Catch` API. */
  var name: String

  /** Use `Catch.expr:Expr` in the `haxe.macro.Expr.Catch` API. */
  var expr: Expr

}
