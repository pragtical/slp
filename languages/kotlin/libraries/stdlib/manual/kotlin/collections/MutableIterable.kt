package kotlin.collections

/** Classes that inherit from this interface can be represented as a sequence of elements that can be iterated over and that supports removing elements during iteration. */
interface MutableIterable<out T> : Iterable<T> {
}

/** Returns an iterator over the elements of this sequence that supports removing elements during iteration. */
fun MutableIterable.iterator(): MutableIterator<T>

/** Removes all elements from this MutableIterable that match the given predicate.
 * @see kotlin.collections.removeAll */
fun <T> MutableIterable<T>.removeAll(predicate: (T) -> Boolean): Boolean

/** Retains only elements of this MutableIterable that match the given predicate.
 * @see kotlin.collections.retainAll */
fun <T> MutableIterable<T>.retainAll(predicate: (T) -> Boolean): Boolean
