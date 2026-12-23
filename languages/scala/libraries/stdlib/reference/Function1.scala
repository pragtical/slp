import scala.Function1

/** Members of `scala.Function1` from the Scala standard library. */
class Function1 {

  /** Converts an optional function to a partial function. */
  def unlift(): PartialFunction[A, B]

  /** Applies the body of this function to the argument. */
  def apply(v1: T1): R

  /** Composes two instances of `Function1` in a new `Function1`, with this function applied last. */
  def compose(g: A => T1): A => R

  /** Composes two instances of `Function1` in a new `Function1`, with this function applied first. */
  def andThen(g: R => A): T1 => A

}
