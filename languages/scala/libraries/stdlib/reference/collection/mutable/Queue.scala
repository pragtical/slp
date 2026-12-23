import scala.collection.mutable.Queue

/** Members of `scala.collection.mutable.Queue` from the Scala standard library. */
class Queue {

  /** Add elements to the end of this queue. */
  def enqueue(elem: A): this.type

  /** Enqueue two or more elements at the end of the queue. The last element of the sequence will be on end of the queue. */
  def enqueue(elem1: A, elem2: A, elems: A*): this.type

  /** Enqueues all elements in the given iterable object into the queue. The last element in the iterable object will be on front of the new queue. */
  def enqueueAll(elems: scala.collection.IterableOnce[A]): this.type

  /** Removes the first element from this queue and returns it. */
  def dequeue(): A

  /** Returns the first element in the queue which satisfies the given predicate, and removes this element from the queue. */
  def dequeueFirst(p: A => Boolean): Option[A]

  /** Returns all elements in the queue which satisfy the given predicate, and removes those elements from the queue. */
  def dequeueAll(p: A => Boolean): scala.collection.immutable.Seq[A]

  /** Returns and dequeues all elements from the queue which satisfy the given predicate. */
  def dequeueWhile(f: A => Boolean): scala.collection.Seq[A]

  /** Returns the first element in the queue, or throws an error if there is no element contained in the queue. */
  def front(): A

}
