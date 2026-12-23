import scala.collection.mutable.ReusableBuilder

/** Members of `scala.collection.mutable.ReusableBuilder` from the Scala standard library. */
class ReusableBuilder {

  /** Clears the contents of this builder. After execution of this method, the builder will contain no elements. */
  def clear(): Unit    // Note: overriding for Scaladoc only!

  /** Produces a collection from the added elements. */
  def result(): To    // Note: overriding for Scaladoc only!

}
