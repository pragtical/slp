import scala.util.DynamicVariable

/** Members of `scala.util.DynamicVariable` from the Scala standard library. */
class DynamicVariable {

  /** Retrieves the current value */
  def value(): T

  /** Sets the value of the variable while executing the specified thunk. */
  def withValue(newval: T)(thunk: => S): S

}
