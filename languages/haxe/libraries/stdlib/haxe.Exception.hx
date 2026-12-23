import haxe.Exception;
/** Base class for exceptions. */
class Exception {

  /** Exception message. */
  var message: String

  /** The call stack at the moment of the exception creation. */
  var stack: CallStack

  /** Contains an exception, which was passed to `previous` constructor argument. */
  var previous: Null<Exception>

  /** Native exception, which caused this exception. */
  var native: Any

  /** Create a new Exception instance. */
  function new(message:String, ?previous:Exception, ?native:Any): Void

  /** Returns exception message. */
  function toString(): String

  /** Detailed exception description. */
  function details(): String
}
