package kotlin.collections

/** An iterator over a mutable collection. Provides the ability to remove elements while iterating. */
interface MutableIterator<out T> : Iterator<T> {
}

/** Removes from the underlying collection the last element returned by this iterator. */
fun MutableIterator.remove(): Unit
