package kotlin.collections

/** A base class to simplify implementing iterators so that implementations only have to implement computeNext to implement the iterator, calling done when the iteration is complete. */
class AbstractIterator<T> : Iterator<T> {
}

/** Construct `AbstractIterator` with `AbstractIterator()`. */
class AbstractIterator() {
}

/** Computes the next item in the iterator. */
fun AbstractIterator.computeNext(): Unit

/** Sets the state to done so that the iteration terminates. */
fun AbstractIterator.done(): Unit

/** Returns true if the iteration has more elements. */
fun AbstractIterator.hasNext(): Boolean

/** Returns the next element in the iteration. */
fun AbstractIterator.next(): T

/** Sets the next value in the iteration, called from the computeNext function */
fun AbstractIterator.setNext(value: T): Unit
