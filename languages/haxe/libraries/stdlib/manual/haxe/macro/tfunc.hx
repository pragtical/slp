import haxe.macro.Type.TFunc;

/** Represents a function in the typed AST. */
class TFunc {

  /** Use `TFunc.t:Type` in the `haxe.macro.Type.TFunc` API. */
  var t: Type

  /** Use `TFunc.expr:TypedExpr` in the `haxe.macro.Type.TFunc` API. */
  var expr: TypedExpr

  /** Use `TFunc.args:Array<{value:Null<TypedExpr>, v:TVar}>` in the `haxe.macro.Type.TFunc` API. */
  var args: Array<{value:Null<TypedExpr>, v:TVar}>

}
