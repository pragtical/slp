import scala.collection.mutable.ArrayBuilder

/** Members of `scala.collection.mutable.ArrayBuilder` from the Scala standard library. */
class ArrayBuilder {

  /** Current number of elements. */
  def length(): Int

  /** Current number of elements. */
  def knownSize(): Int

  /** Adds all elements of an array. */
  def addAll(xs: Array[_ <: T]): this.type

  /** Adds a slice of an array. */
  def addAll(xs: Array[_ <: T], offset: Int, length: Int): this.type

  /** Creates a new arraybuilder of type `T`. */
  def make(): ArrayBuilder[T]

}
