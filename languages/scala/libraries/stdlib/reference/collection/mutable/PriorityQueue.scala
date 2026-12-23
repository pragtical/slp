import scala.collection.mutable.PriorityQueue

/** Members of `scala.collection.mutable.PriorityQueue` from the Scala standard library. */
class PriorityQueue {

  /** Alias for `size`. */
  def length(): Int

  /** Replaces the contents of this PriorityQueue with the mapped result. */
  def mapInPlace(f: A => A): this.type

  /** Inserts a single element into the priority queue. */
  def addOne(elem: A): this.type

  /** Adds all elements to the queue. */
  def enqueue(elems: A*): Unit

  /** Returns the element with the highest priority in the queue, and removes this element from the queue. */
  def dequeue(): A

  /** Dequeues all elements and returns them in a sequence, in priority order. */
  def dequeueAll(): immutable.Seq[A1]

  /** Returns the element with the highest priority in the queue, or throws an error if there is no element contained in the queue. */
  def head(): A

  /** Removes all elements from the queue. After this operation is completed, the queue will be empty. */
  def clear(): Unit

  /** Returns an iterator which yields all the elements. */
  def iterator(): Iterator[A]

  /** Returns the reverse of this priority queue. The new priority queue has the same elements as the original, but the opposite ordering. */
  def reverse(): PriorityQueue[A]

  /** Returns an iterator which yields all the elements in the reverse order than that returned by the method `iterator`. */
  def reverseIterator(): Iterator[A]

  /** Returns a regular queue containing the same elements. */
  def toQueue(): Queue[A]

  /** Converts this PriorityQueue to a list. */
  def toList(): immutable.List[A]

  /** This method clones the priority queue. */
  def clone(): PriorityQueue[A]

}
