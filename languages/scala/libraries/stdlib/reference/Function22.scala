import scala.Function22

/** Members of `scala.Function22` from the Scala standard library. */
class Function22 {

  /** Applies the body of this function to the arguments. */
  def apply(v1: T1, v2: T2, v3: T3, v4: T4, v5: T5, v6: T6, v7: T7, v8: T8, v9: T9, v10: T10, v11: T11, v12: T12, v13: T13, v14: T14, v15: T15, v16: T16, v17: T17, v18: T18, v19: T19, v20: T20, v21: T21, v22: T22): R

  /** Creates a curried version of this function. */
  def curried(): T1 => T2 => T3 => T4 => T5 => T6 => T7 => T8 => T9 => T10 => T11 => T12 => T13 => T14 => T15 => T16 => T17 => T18 => T19 => T20 => T21 => T22 => R

  /** Creates a tupled version of this function: instead of 22 arguments, it accepts a single `scala.Tuple22` argument. */
  def tupled(): ((T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22)) => R

}
