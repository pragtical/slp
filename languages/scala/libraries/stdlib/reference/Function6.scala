import scala.Function6

/** Members of `scala.Function6` from the Scala standard library. */
class Function6 {

  /** Applies the body of this function to the arguments. */
  def apply(v1: T1, v2: T2, v3: T3, v4: T4, v5: T5, v6: T6): R

  /** Creates a curried version of this function. */
  def curried(): T1 => T2 => T3 => T4 => T5 => T6 => R

  /** Creates a tupled version of this function: instead of 6 arguments, it accepts a single `scala.Tuple6` argument. */
  def tupled(): ((T1, T2, T3, T4, T5, T6)) => R

}
