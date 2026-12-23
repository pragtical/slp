import scala.PartialFunction

/** Members of `scala.PartialFunction` from the Scala standard library. */
class PartialFunction {

  /** Tries to extract a `B` from an `A` in a pattern matching expression. */
  def unapply(a: A): Option[B]

  /** Returns an extractor object with a `unapplySeq` method, which extracts each element of a sequence data. */
  def elementWise(): ElementWiseExtractor[A, B]

  /** Checks if a value is contained in the function's domain. */
  def isDefinedAt(x: A): Boolean

  /** Composes this partial function with a fallback partial function which gets applied where this partial function is not defined. */
  def orElse(that: PartialFunction[A1, B1]): PartialFunction[A1, B1]

  /** Composes this partial function with a transformation function that gets applied to results of this partial function. */
  def andThen(k: B => C): PartialFunction[A, C]

  /** Composes this partial function with another partial function that gets applied to results of this partial function. */
  def andThen(k: PartialFunction[B, C]): PartialFunction[A, C]

  /** Composes another partial function `k` with this partial function so that this partial function gets applied to results of `k`. */
  def compose(k: PartialFunction[R, A]): PartialFunction[R, B]

  /** Turns this partial function into a plain function returning an `Option` result. @see Function.unlift @return a function that takes an argument `x` to `Some(this(x))` if `this` is defined for `x`, and to `None` otherwise. */
  def lift(): A => Option[B]

  /** Applies this partial function to the given argument when it is contained in the function domain. Applies fallback function where this partial function is not defined. */
  def applyOrElse(x: A1, default: A1 => B1): B1

  /** Composes this partial function with an action function which gets applied to results of this partial function. The action function is invoked only for its side effects; its result is ignored. */
  def runWith(action: B => U): A => Boolean

  /** Converts an ordinary function to a partial function. Note that calling `isDefinedAt(x)` on this partial function will return `true` for every `x`. @param f an ordinary function @return a partial function which delegates to the ordinary function `f` */
  def fromFunction(f: A => B): PartialFunction[A, B]

  /** The partial function with empty domain. Any attempt to invoke empty partial function leads to throwing `scala.MatchError` exception. */
  def empty(): PartialFunction[A, B]

  /** A Boolean test that is the result of the given function where defined, and `false` otherwise. */
  def cond(x: A)(pf: PartialFunction[A, Boolean]): Boolean

  /** Applies the function to the given value if defined, and returns the result in a `Some`; otherwise, returns `None`. */
  def condOpt(x: A)(pf: PartialFunction[A, B]): Option[B]

}
