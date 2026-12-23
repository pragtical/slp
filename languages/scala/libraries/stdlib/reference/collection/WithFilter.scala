import scala.collection.WithFilter

/** Members of `scala.collection.WithFilter` from the Scala standard library. */
class WithFilter {

  /** Builds a new collection by applying a function to all elements of the `filtered` outer WithFilter. */
  def map(f: A => B): CC[B]

  /** Builds a new collection by applying a function to all elements of the `filtered` outer WithFilter containing this `WithFilter` instance that satisfy */
  def flatMap(f: A => IterableOnce[B]): CC[B]

  /** Applies a function `f` to all elements of the `filtered` outer WithFilter. */
  def foreach(f: A => U): Unit

  /** Further refines the filter for this `filtered` WithFilter. */
  def withFilter(q: A => Boolean): WithFilter[A, CC]

}
