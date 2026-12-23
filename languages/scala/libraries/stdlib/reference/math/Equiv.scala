import scala.math.Equiv

/** Members of `scala.math.Equiv` from the Scala standard library. */
class Equiv {

  /** Returns `true` iff `x` is equivalent to `y`. */
  def equiv(x: T, y: T): Boolean

  /** Not in the standard scope due to the potential for divergence: For instance `implicitly[Equiv[Any]]` diverges in its presence. */
  def seqEquiv(implicit eqv: Equiv[T]): Equiv[CC[T]]

}
