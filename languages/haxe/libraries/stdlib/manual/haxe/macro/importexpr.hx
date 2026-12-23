import haxe.macro.Expr.ImportExpr;

/** Represents the import expression. */
class ImportExpr {

  /** Use `ImportExpr.path:Array<{pos:Position, name:String}>` in the `haxe.macro.Expr.ImportExpr` API. */
  var path: Array<{pos:Position, name:String}>

  /** Use `ImportExpr.mode:ImportMode` in the `haxe.macro.Expr.ImportExpr` API. */
  var mode: ImportMode

}
