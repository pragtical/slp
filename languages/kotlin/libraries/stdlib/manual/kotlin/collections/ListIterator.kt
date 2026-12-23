package kotlin.collections

/** An iterator over a collection that supports indexed access. */
interface ListIterator<out T> : Iterator<T> {
}

/** Returns true if the iteration has more elements. */
fun ListIterator.hasNext(): Boolean

/** Returns true if there are elements in the iteration before the current element. */
fun ListIterator.hasPrevious(): Boolean

/** Returns the next element in the iteration. */
fun ListIterator.next(): T

/** Returns the index of the element that would be returned by a subsequent call to next. */
fun ListIterator.nextIndex(): Int

/** Returns the previous element in the iteration and moves the cursor position backwards. */
fun ListIterator.previous(): T

/** Returns the index of the element that would be returned by a subsequent call to previous. */
fun ListIterator.previousIndex(): Int
