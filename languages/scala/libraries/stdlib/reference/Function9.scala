import scala.Function9

/** Members of `scala.Function9` from the Scala standard library. */
class Function9 {

  /** Applies the body of this function to the arguments. */
  def apply(v1: T1, v2: T2, v3: T3, v4: T4, v5: T5, v6: T6, v7: T7, v8: T8, v9: T9): R

  /** Creates a curried version of this function. */
  def curried(): T1 => T2 => T3 => T4 => T5 => T6 => T7 => T8 => T9 => R

  /** Creates a tupled version of this function: instead of 9 arguments, it accepts a single `scala.Tuple9` argument. */
  def tupled(): ((T1, T2, T3, T4, T5, T6, T7, T8, T9)) => R

}
