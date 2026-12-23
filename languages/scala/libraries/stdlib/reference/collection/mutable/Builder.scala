import scala.collection.mutable.Builder

/** Members of `scala.collection.mutable.Builder` from the Scala standard library. */
class Builder {

  /** Clears the contents of this builder. After execution of this method the builder will contain no elements. */
  def clear(): Unit

  /** Result collection consisting of all elements appended so far. */
  def result(): To

  /** Gives a hint how many elements are expected to be added in total by the time `result` is called. */
  def sizeHint(size: Int): Unit

  /** Gives a hint that the `result` of this builder is expected to have the same size as the given collection, plus some delta. */
  def sizeHint(coll: scala.collection.IterableOnce[_], delta: Int = 0): Unit

  /** A builder resulting from this builder by mapping the result using `f`. */
  def mapResult(f: To => NewTo): Builder[A, NewTo]

}
