import scala.collection.mutable.ListBuffer

/** Members of `scala.collection.mutable.ListBuffer` from the Scala standard library. */
class ListBuffer {

  /** Prepends the elements of this buffer to a given list */
  def prependToList(xs: List[A]): List[A]

  /** Replaces the contents of this ListBuffer with the mapped result. */
  def mapInPlace(f: A => A): this.type

  /** Replaces the contents of this ListBuffer with the flatmapped result. */
  def flatMapInPlace(f: A => IterableOnce[A]): this.type

  /** Replaces the contents of this ListBuffer with the filtered result. */
  def filterInPlace(p: A => Boolean): this.type

  /** Selects the last element. */
  def last(): A

  /** Optionally selects the last element. */
  def lastOption(): Option[A]

}
