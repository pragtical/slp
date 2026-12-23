import scala.collection.immutable.Queue

/** Members of `scala.collection.immutable.Queue` from the Scala standard library. */
class Queue {

  /** Returns the `n`-th element of this queue. The first element is at position `0`. */
  def apply(n: Int): A

  /** Returns the elements in the list as an iterator */
  def iterator(): Iterator[A]

  /** Checks if the queue is empty. */
  def isEmpty(): Boolean

  /** Returns the length of the queue. */
  def length(): Int

  /** Creates a new queue with element added at the end of the old queue. */
  def enqueue(elem: B): Queue[B]

  /** Creates a new queue with all elements provided by an `Iterable` object added at the end of the old queue. */
  def enqueueAll(iter: scala.collection.Iterable[B]): Queue[B]

  /** Returns a tuple with the first element in the queue, and a new queue with this element removed. */
  def dequeue(): (A, Queue[A])

  /** Optionally retrieves the first element and a queue of the remaining elements. */
  def dequeueOption(): Option[(A, Queue[A])]

  /** Returns the first element in the queue, or throws an error if there is no element contained in the queue. */
  def front(): A

  /** Returns a string representation of this queue. */
  def toString(): String

}
