import haxe.macro.Expr.Var;

/** Represents a variable in the AST. */
class Var {

  /** Use `Var.type:Null<ComplexType>` in the `haxe.macro.Expr.Var` API. */
  var type: Null<ComplexType>

  /** Use `Var.namePos:Null<Position>` in the `haxe.macro.Expr.Var` API. */
  var namePos: Null<Position>

  /** Use `Var.name:String` in the `haxe.macro.Expr.Var` API. */
  var name: String

  /** Use `Var.meta:Null<Metadata>` in the `haxe.macro.Expr.Var` API. */
  var meta: Null<Metadata>

  /** Use `Var.isStatic:Null<Bool>` in the `haxe.macro.Expr.Var` API. */
  var isStatic: Null<Bool>

  /** Use `Var.isFinal:Null<Bool>` in the `haxe.macro.Expr.Var` API. */
  var isFinal: Null<Bool>

  /** Use `Var.expr:Null<Expr>` in the `haxe.macro.Expr.Var` API. */
  var expr: Null<Expr>

}
