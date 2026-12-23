import haxe.macro.Expr.FunctionArg;

/** Represents a function argument in the AST. */
class FunctionArg {

  /** Use `FunctionArg.value:Null<Expr>` in the `haxe.macro.Expr.FunctionArg` API. */
  var value: Null<Expr>

  /** Use `FunctionArg.type:Null<ComplexType>` in the `haxe.macro.Expr.FunctionArg` API. */
  var type: Null<ComplexType>

  /** Use `FunctionArg.opt:Null<Bool>` in the `haxe.macro.Expr.FunctionArg` API. */
  var opt: Null<Bool>

  /** Use `FunctionArg.name:String` in the `haxe.macro.Expr.FunctionArg` API. */
  var name: String

  /** Use `FunctionArg.meta:Null<Metadata>` in the `haxe.macro.Expr.FunctionArg` API. */
  var meta: Null<Metadata>

}
