import haxe.Exception;

/** Base class for exceptions. */
class Exception {

  /** Available on cs */
  static function caught(value:Any): Exception

  /** Available on cs */
  static function thrown(value:Any): Any

  /** Create a new Exception instance. */
  function new(message:String, ?previous:Exception, ?native:Any): Void

  /** Exception message. */
  var message: String

  /** Native exception, which caused this exception. */
  var native: Any

  /** Contains an exception, which was passed to previous constructor argument. */
  var previous: Null<Exception>

  /** The call stack at the moment of the exception creation. */
  var stack: CallStack

  /** Detailed exception description. */
  function details(): String

  /** Returns exception message. */
  function toString(): String

  /** Available on cs */
  function unwrap(): Any

}
