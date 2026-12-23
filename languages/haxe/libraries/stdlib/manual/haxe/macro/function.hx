import haxe.macro.Expr.Function;

/** Represents a function in the AST. */
class Function {

  /** Use `Function.ret:Null<ComplexType>` in the `haxe.macro.Expr.Function` API. */
  var ret: Null<ComplexType>

  /** Use `Function.params:Null<Array<TypeParamDecl>>` in the `haxe.macro.Expr.Function` API. */
  var params: Null<Array<TypeParamDecl>>

  /** Use `Function.expr:Null<Expr>` in the `haxe.macro.Expr.Function` API. */
  var expr: Null<Expr>

  /** Use `Function.args:Array<FunctionArg>` in the `haxe.macro.Expr.Function` API. */
  var args: Array<FunctionArg>

}
