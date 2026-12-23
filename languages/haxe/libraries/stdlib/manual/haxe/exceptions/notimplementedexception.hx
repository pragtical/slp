import haxe.exceptions.NotImplementedException;

/** An exception that is thrown when requested function or operation does not have an implementation. */
class NotImplementedException {

  /** Use `NotImplementedException.new(message:String = "Not implemented", ?previous:Exception, ?pos:Null<PosInfos>)` in the `haxe.exceptions.NotImplementedException` API. */
  function new(message:String = "Not implemented", ?previous:Exception, ?pos:Null<PosInfos>): Void

}
