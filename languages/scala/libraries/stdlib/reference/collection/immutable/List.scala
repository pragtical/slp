import scala.collection.immutable.List

/** Members of `scala.collection.immutable.List` from the Scala standard library. */
class List {

  /** Adds the elements of a given list in reverse order in front of this list. `xs reverse_::: ys` is equivalent to `xs.reverse ::: ys` but is more efficient. */
  def reverse_(): ::[B >: A](prefix: List[B]): List[B]

  /** Builds a new list by applying a function to all elements of this list. Like `xs map f`, but returns `xs` unchanged if function `f` maps all elements to themselves (as determined by `eq`). */
  def mapConserve(f: A => B): List[B]

}
