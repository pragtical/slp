import scala.Function

/** Members of `scala.Function` from the Scala standard library. */
class Function {

  /** Given a sequence of functions `f,,1,,`, ..., `f,,n,,`, return the function `f,,1,, andThen ... andThen f,,n,,`. */
  def chain(fs: scala.collection.Seq[T => T]): T => T

  /** The constant function. */
  def const(x: T)(y: U): T

  /** Turns a function `A => Option[B]` into a `PartialFunction[A, B]`. */
  def unlift(f: T => Option[R]): PartialFunction[T, R]

  /** Uncurrying for functions of arity 2. This transforms a unary function returning another unary function into a function of arity 2. */
  def uncurried(f: T1 => T2 => R): (T1, T2) => R

  /** Uncurrying for functions of arity 3. */
  def uncurried(f: T1 => T2 => T3 => R): (T1, T2, T3) => R

  /** Uncurrying for functions of arity 4. */
  def uncurried(f: T1 => T2 => T3 => T4 => R): (T1, T2, T3, T4) => R

  /** Uncurrying for functions of arity 5. */
  def uncurried(f: T1 => T2 => T3 => T4 => T5 => R): (T1, T2, T3, T4, T5) => R

  /** Un-tupling for functions of arity 2. This transforms a function taking a pair of arguments into a binary function which takes each argument separately. */
  def untupled(f: ((T1, T2)) => R): (T1, T2) => R

  /** Un-tupling for functions of arity 3. This transforms a function taking a triple of arguments into a ternary function which takes each argument separately. */
  def untupled(f: ((T1, T2, T3)) => R): (T1, T2, T3) => R

  /** Un-tupling for functions of arity 4. This transforms a function taking a 4-tuple of arguments into a function of arity 4 which takes each argument separately. */
  def untupled(f: ((T1, T2, T3, T4)) => R): (T1, T2, T3, T4) => R

  /** Un-tupling for functions of arity 5. This transforms a function taking a 5-tuple of arguments into a function of arity 5 which takes each argument separately. */
  def untupled(f: ((T1, T2, T3, T4, T5)) => R): (T1, T2, T3, T4, T5) => R

}
