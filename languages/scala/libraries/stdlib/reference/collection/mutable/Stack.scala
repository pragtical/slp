import scala.collection.mutable.Stack

/** Members of `scala.collection.mutable.Stack` from the Scala standard library. */
class Stack {

  /** Adds elements to the top of this stack. */
  def push(elem: A): this.type

  /** Pushes two or more elements onto the stack. The last element of the sequence will be on top of the new stack. */
  def push(elem1: A, elem2: A, elems: A*): this.type

  /** Pushes all elements in the given iterable object onto the stack. The last element in the iterable object will be on top of the new stack. */
  def pushAll(elems: scala.collection.IterableOnce[A]): this.type

  /** Removes the top element from this stack and returns it. */
  def pop(): A

  /** Pops all elements from this stack and returns it. */
  def popAll(): scala.collection.Seq[A]

  /** Returns and removes all elements from the top of this stack which satisfy the given predicate. */
  def popWhile(f: A => Boolean): scala.collection.Seq[A]

  /** Returns the top element of the stack. This method will not remove the element from the stack. An error is signaled if there is no element on the stack. */
  def top(): A

}
