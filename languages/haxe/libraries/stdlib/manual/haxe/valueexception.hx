import haxe.ValueException;

/** An exception containing arbitrary value. */
class ValueException {

  /** Use `ValueException.new(value:Any, ?previous:Exception, ?native:Any)` in the `haxe.ValueException` API. */
  function new(value:Any, ?previous:Exception, ?native:Any): Void

  /** Thrown value. */
  var value: Any

  /** Available on cs */
  function unwrap(): Any

}
