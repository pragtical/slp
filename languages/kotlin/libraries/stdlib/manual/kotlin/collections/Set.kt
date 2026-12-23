package kotlin.collections

/** Returns a set containing all elements of the original set except the given element.
 * @see kotlin.collections.minus */
fun <T> Set<T>.minus(element: T): Set<T>

/** Returns a set containing all elements of the original set except the elements contained in the given elements array.
 * @see kotlin.collections.minus */
fun <T> Set<T>.minus(elements: Array<out T>): Set<T>

/** Returns a set containing all elements of the original set except the elements contained in the given elements collection.
 * @see kotlin.collections.minus */
fun <T> Set<T>.minus(elements: Iterable<T>): Set<T>

/** Returns a set containing all elements of the original set except the elements contained in the given elements sequence.
 * @see kotlin.collections.minus */
fun <T> Set<T>.minus(elements: Sequence<T>): Set<T>

/** Returns a set containing all elements of the original set except the given element.
 * @see kotlin.collections.minusElement */
fun <T> Set<T>.minusElement(element: T): Set<T>

/** Returns this Set if it's not null and the empty set otherwise.
 * @see kotlin.collections.orEmpty */
fun <T> Set<T>?.orEmpty(): Set<T>

/** Returns a set containing all elements of the original set and then the given element if it isn't already in this set.
 * @see kotlin.collections.plus */
fun <T> Set<T>.plus(element: T): Set<T>

/** Returns a set containing all elements of the original set and the given elements array, which aren't already in this set.
 * @see kotlin.collections.plus */
fun <T> Set<T>.plus(elements: Array<out T>): Set<T>

/** Returns a set containing all elements of the original set and the given elements collection, which aren't already in this set. The returned set preserves the element iteration order of the original set.
 * @see kotlin.collections.plus */
fun <T> Set<T>.plus(elements: Iterable<T>): Set<T>

/** Returns a set containing all elements of the original set and the given elements sequence, which aren't already in this set.
 * @see kotlin.collections.plus */
fun <T> Set<T>.plus(elements: Sequence<T>): Set<T>

/** Returns a set containing all elements of the original set and then the given element if it isn't already in this set.
 * @see kotlin.collections.plusElement */
fun <T> Set<T>.plusElement(element: T): Set<T>

/** A generic unordered collection of unique elements. The interface allows checking if an element is contained by it and iterating over all elements. Complex operations are built upon this functionality and provided in form of kotlin.collections extension functions. */
interface Set<out E> : Collection<E> {
}

/** Returns a view with the JsReadonlySet methods to consume it in JavaScript as a regular readonly Set. Structural changes in the base set are synchronized with the view. */
fun Set.asJsReadonlySetView(): JsReadonlySet<E>

/** Checks if the specified element is contained in this collection. */
fun Set.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun Set.containsAll(elements: Collection<E>): Boolean

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun Set.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun Set.iterator(): Iterator<E>

/** Returns the size of the collection. */
val Set.size: Int
