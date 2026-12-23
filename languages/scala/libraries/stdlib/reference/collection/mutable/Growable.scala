import scala.collection.mutable.Growable

/** Members of `scala.collection.mutable.Growable` from the Scala standard library. */
class Growable {

  /** Use `Growable.addOne(elem: A)` from `scala.collection.mutable.Growable`. */
  def addOne(elem: A): this.type

  /** Use `Growable.addAll(@deprecatedName("xs") elems: IterableOnce[A])` from `scala.collection.mutable.Growable`. */
  def addAll(@deprecatedName("xs") elems: IterableOnce[A]): this.type

  /** The number of elements in the collection under construction, if it can be cheaply computed, -1 otherwise. */
  def knownSize(): Int

  /** Fills a `Growable` instance with the elements of a given iterable. */
  def from(empty: Growable[A], it: collection.IterableOnce[A]): empty.type

  /** Clears the Growable's contents. After this operation, the Growable is empty. */
  def clear(): Unit

}
