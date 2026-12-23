import haxe.macro.Expr.Error;

/** This error can be used to handle or produce compilation errors in macros. */
class Error {

  /** Instantiates an error with given message and position. */
  function new(message:String, pos:Position, ?previous:Exception): Void

  /** The position of the error. */
  var pos: Position

}
