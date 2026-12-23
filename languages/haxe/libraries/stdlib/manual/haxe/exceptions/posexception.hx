import haxe.exceptions.PosException;

/** An exception that carry position information of a place where it was created. */
class PosException {

  /** Use `PosException.new(message:String, ?previous:Exception, ?pos:Null<PosInfos>)` in the `haxe.exceptions.PosException` API. */
  function new(message:String, ?previous:Exception, ?pos:Null<PosInfos>): Void

  /** Position where this exception was created. */
  var posInfos: PosInfos

  /** Returns exception message. */
  function toString(): String

}
