import haxe.macro.Expr.Position;

/** Represents a position in a file. */
class Position {

  /** Use `Position.min:Int` in the `haxe.macro.Expr.Position` API. */
  var min: Int

  /** Use `Position.max:Int` in the `haxe.macro.Expr.Position` API. */
  var max: Int

  /** Use `Position.file:String` in the `haxe.macro.Expr.Position` API. */
  var file: String

}
