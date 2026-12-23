import scala.Function3

/** Members of `scala.Function3` from the Scala standard library. */
class Function3 {

  /** Applies the body of this function to the arguments. */
  def apply(v1: T1, v2: T2, v3: T3): R

  /** Creates a curried version of this function. */
  def curried(): T1 => T2 => T3 => R

  /** Creates a tupled version of this function: instead of 3 arguments, it accepts a single `scala.Tuple3` argument. */
  def tupled(): ((T1, T2, T3)) => R

}
