import scala.math.Ordered

/** Members of `scala.math.Ordered` from the Scala standard library. */
class Ordered {

  /** Result of comparing `this` with operand `that`. */
  def compare(that: A): Int

  /** Result of comparing `this` with operand `that`. */
  def compareTo(that: A): Int

  /** Lens from `Ordering[T]` to `Ordered[T]` */
  def orderingToOrdered(x: T)(implicit ord: Ordering[T]): Ordered[T]

}
