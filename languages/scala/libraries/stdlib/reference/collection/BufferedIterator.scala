import scala.collection.BufferedIterator

/** Members of `scala.collection.BufferedIterator` from the Scala standard library. */
class BufferedIterator {

  /** Returns next element of iterator without advancing beyond it. */
  def head(): A

  /** Returns an option of the next element of an iterator without advancing beyond it. */
  def headOption(): Option[A]

}
