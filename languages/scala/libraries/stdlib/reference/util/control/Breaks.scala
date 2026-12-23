import scala.util.control.Breaks

/** Members of `scala.util.control.Breaks` from the Scala standard library. */
class Breaks {

  /** A block from which one can exit with a `break`. The `break` may be executed further down in the call stack provided that it is called on the exact same instance of `Breaks`. */
  def breakable(op: => Unit): Unit

  /** Tries a computation that produces a value, supplying a default to be used if the computation terminates with a `break`. */
  def tryBreakable(op: => T): TryBlock[T]

  /** Breaks from the dynamically closest enclosing `breakable` block that also uses this `Breaks` instance. */
  def break(): Nothing

}
