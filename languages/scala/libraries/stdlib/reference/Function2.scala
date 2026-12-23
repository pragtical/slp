import scala.Function2

/** Members of `scala.Function2` from the Scala standard library. */
class Function2 {

  /** Applies the body of this function to the arguments. */
  def apply(v1: T1, v2: T2): R

  /** Creates a curried version of this function. */
  def curried(): T1 => T2 => R

  /** Creates a tupled version of this function: instead of 2 arguments, it accepts a single `scala.Tuple2` argument. */
  def tupled(): ((T1, T2)) => R

}
