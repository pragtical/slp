package kotlin.collections

/** Adds all elements of the given elements collection to this MutableCollection.
 * @see kotlin.collections.addAll */
fun <T> MutableCollection<in T>.addAll(elements: Iterable<T>): Boolean

/** Adds all elements of the given elements sequence to this MutableCollection.
 * @see kotlin.collections.addAll */
fun <T> MutableCollection<in T>.addAll(elements: Sequence<T>): Boolean

/** Adds all elements of the given elements array to this MutableCollection.
 * @see kotlin.collections.addAll */
fun <T> MutableCollection<in T>.addAll(elements: Array<out T>): Boolean

/** Removes a single instance of the specified element from this mutable collection.
 * @see kotlin.collections.minusAssign */
fun <T> MutableCollection<in T>.minusAssign(element: T): Unit

/** Removes all elements contained in the given elements collection from this mutable collection.
 * @see kotlin.collections.minusAssign */
fun <T> MutableCollection<in T>.minusAssign(elements: Iterable<T>): Unit

/** Removes all elements contained in the given elements array from this mutable collection.
 * @see kotlin.collections.minusAssign */
fun <T> MutableCollection<in T>.minusAssign(elements: Array<T>): Unit

/** Removes all elements contained in the given elements sequence from this mutable collection.
 * @see kotlin.collections.minusAssign */
fun <T> MutableCollection<in T>.minusAssign(elements: Sequence<T>): Unit

/** A generic collection of elements that supports iterating, adding and removing elements, as well as checking if the collection contains some elements. Complex operations are built upon this functionality and provided in form of kotlin.collections extension functions. */
interface MutableCollection<E> : Collection<E> , MutableIterable<E> {
}

/** Adds the specified element to the collection. */
fun MutableCollection.add(element: E): Boolean

/** Adds all of the elements of the specified collection to this collection. */
fun MutableCollection.addAll(elements: Collection<E>): Boolean

/** Removes all elements from this collection. */
fun MutableCollection.clear(): Unit

/** Returns an iterator over the elements of this object. */
fun MutableCollection.iterator(): MutableIterator<E>

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun MutableCollection.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun MutableCollection.removeAll(elements: Collection<E>): Boolean

/** Retains only the elements in this collection that are contained in the specified collection. */
fun MutableCollection.retainAll(elements: Collection<E>): Boolean

/** Adds the specified element to this mutable collection.
 * @see kotlin.collections.plusAssign */
fun <T> MutableCollection<in T>.plusAssign(element: T): Unit

/** Adds all elements of the given elements collection to this mutable collection.
 * @see kotlin.collections.plusAssign */
fun <T> MutableCollection<in T>.plusAssign(elements: Iterable<T>): Unit

/** Adds all elements of the given elements array to this mutable collection.
 * @see kotlin.collections.plusAssign */
fun <T> MutableCollection<in T>.plusAssign(elements: Array<T>): Unit

/** Adds all elements of the given elements sequence to this mutable collection.
 * @see kotlin.collections.plusAssign */
fun <T> MutableCollection<in T>.plusAssign(elements: Sequence<T>): Unit

/** Removes a single instance of the specified element from this collection, if it is present.
 * @see kotlin.collections.remove */
fun <T> MutableCollection<out T>.remove(element: T): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection.
 * @see kotlin.collections.removeAll */
fun <T> MutableCollection<out T>.removeAll(elements: Collection<T>): Boolean

/** Removes all elements from this MutableCollection that are also contained in the given elements collection.
 * @see kotlin.collections.removeAll */
fun <T> MutableCollection<in T>.removeAll(elements: Iterable<T>): Boolean

/** Removes all elements from this MutableCollection that are also contained in the given elements sequence.
 * @see kotlin.collections.removeAll */
fun <T> MutableCollection<in T>.removeAll(elements: Sequence<T>): Boolean

/** Removes all elements from this MutableCollection that are also contained in the given elements array.
 * @see kotlin.collections.removeAll */
fun <T> MutableCollection<in T>.removeAll(elements: Array<out T>): Boolean

/** Retains only the elements in this collection that are contained in the specified collection.
 * @see kotlin.collections.retainAll */
fun <T> MutableCollection<out T>.retainAll(elements: Collection<T>): Boolean

/** Retains only elements of this MutableCollection that are contained in the given elements collection.
 * @see kotlin.collections.retainAll */
fun <T> MutableCollection<in T>.retainAll(elements: Iterable<T>): Boolean

/** Retains only elements of this MutableCollection that are contained in the given elements array.
 * @see kotlin.collections.retainAll */
fun <T> MutableCollection<in T>.retainAll(elements: Array<out T>): Boolean

/** Retains only elements of this MutableCollection that are contained in the given elements sequence.
 * @see kotlin.collections.retainAll */
fun <T> MutableCollection<in T>.retainAll(elements: Sequence<T>): Boolean
