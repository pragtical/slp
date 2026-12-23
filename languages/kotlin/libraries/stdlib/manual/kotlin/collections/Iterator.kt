package kotlin.collections

/** Performs the given operation on each element of this Iterator.
 * @see kotlin.collections.forEach */
fun <T> Iterator<T>.forEach(operation: (T) -> Unit): Unit

/** Returns the given iterator itself. This allows to use an instance of iterator in a for loop.
 * @see kotlin.collections.iterator */
fun <T> Iterator<T>.iterator(): Iterator<T>

/** An iterator over a collection or another entity that can be represented as a sequence of elements. Allows to sequentially access the elements. */
interface Iterator<out T> {
}

/** Returns true if the iteration has more elements. */
fun Iterator.hasNext(): Boolean

/** Returns the next element in the iteration. */
fun Iterator.next(): T

/** Returns an Iterator that wraps each element produced by the original iterator into an IndexedValue containing the index of that element and the element itself.
 * @see kotlin.collections.withIndex */
fun <T> Iterator<T>.withIndex(): Iterator<IndexedValue<T>>
