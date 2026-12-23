import haxe.exceptions.ArgumentException;

/** An exception that is thrown when an invalid value provided for an argument of a function. */
class ArgumentException {

  /** Use `ArgumentException.new(argument:String, ?message:String, ?previous:Exception, ?pos:Null<PosInfos>)` in the `haxe.exceptions.ArgumentException` API. */
  function new(argument:String, ?message:String, ?previous:Exception, ?pos:Null<PosInfos>): Void

  /** An argument name. */
  var argument: String

}
