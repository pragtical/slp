import scala.collection.mutable.Shrinkable

/** Members of `scala.collection.mutable.Shrinkable` from the Scala standard library. */
class Shrinkable {

  /** Removes a single element from this Shrinkable. */
  def subtractOne(elem: A): this.type

  /** Removes all elements produced by an iterator from this Shrinkable. */
  def subtractAll(xs: collection.IterableOnce[A]): this.type

}
