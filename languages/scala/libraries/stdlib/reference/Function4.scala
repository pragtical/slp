import scala.Function4

/** Members of `scala.Function4` from the Scala standard library. */
class Function4 {

  /** Applies the body of this function to the arguments. */
  def apply(v1: T1, v2: T2, v3: T3, v4: T4): R

  /** Creates a curried version of this function. */
  def curried(): T1 => T2 => T3 => T4 => R

  /** Creates a tupled version of this function: instead of 4 arguments, it accepts a single `scala.Tuple4` argument. */
  def tupled(): ((T1, T2, T3, T4)) => R

}
