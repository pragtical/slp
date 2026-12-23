package kotlin.collections

/** Returns a reversed mutable view of the original mutable List. All changes made in the original list will be reflected in the reversed one and vice versa.
 * @see kotlin.collections.asReversed */
fun <T> MutableList<T>.asReversed(): MutableList<T>

/** Fills the list with the provided value.
 * @see kotlin.collections.fill */
fun <T> MutableList<T>.fill(value: T): Unit

/** A generic ordered collection of elements that supports adding, replacing and removing elements, as well as iterating over contained elements, accessing them by an index and checking if a collection contains a particular value. */
interface MutableList<E> : List<E> , MutableCollection<E> {
}

/** Adds the specified element to the end of this list. */
fun MutableList.add(element: E): Boolean

/** Inserts an element into the list at the specified index. */
fun MutableList.add(index: Int, element: E): Unit

/** Adds all of the elements of the specified collection to the end of this list. */
fun MutableList.addAll(elements: Collection<E>): Boolean

/** Inserts all of the elements of the specified collection elements into this list at the specified index. */
fun MutableList.addAll(index: Int, elements: Collection<E>): Boolean

/** Returns a view with the JsArray methods to consume it in JavaScript as a regular array. Structural changes in the base list are synchronized with the view, and vice versa. */
fun MutableList.asJsArrayView(): JsArray<E>

/** Removes all elements from this collection. */
fun MutableList.clear(): Unit

/** Returns a list iterator over the elements in this list (in proper sequence). */
fun MutableList.listIterator(): MutableListIterator<E>

/** Returns a list iterator over the elements in this list (in proper sequence), starting at the specified index. */
fun MutableList.listIterator(index: Int): MutableListIterator<E>

/** Removes a single instance of the specified element from this collection, if the collection contains it. */
fun MutableList.remove(element: E): Boolean

/** Removes all of this collection's elements that are also contained in the specified collection. */
fun MutableList.removeAll(elements: Collection<E>): Boolean

/** Removes an element at the specified index from the list. */
fun MutableList.removeAt(index: Int): E

/** Retains only the elements in this collection that are contained in the specified collection. */
fun MutableList.retainAll(elements: Collection<E>): Boolean

/** Replaces the element at the specified position in this list with the specified element. */
fun MutableList.set(index: Int, element: E): E

/** Returns a view of the portion of this list between the specified fromIndex (inclusive) and toIndex (exclusive). The returned list is backed by this list, so changes in the returned list are reflected in this list, and vice versa. */
fun MutableList.subList(fromIndex: Int, toIndex: Int): MutableList<E>

/** Use removeAt(index) instead.
 * @see kotlin.collections.remove */
fun <T> MutableList<T>.remove(index: Int): T

/** Removes all elements from this MutableList that match the given predicate.
 * @see kotlin.collections.removeAll */
fun <T> MutableList<T>.removeAll(predicate: (T) -> Boolean): Boolean

/** Removes the first element from this mutable list and returns that removed element, or throws NoSuchElementException if this list is empty.
 * @see kotlin.collections.removeFirst */
fun <T> MutableList<T>.removeFirst(): T

/** Removes the first element from this mutable list and returns that removed element, or returns null if this list is empty.
 * @see kotlin.collections.removeFirstOrNull */
fun <T> MutableList<T>.removeFirstOrNull(): T?

/** Removes the last element from this mutable list and returns that removed element, or throws NoSuchElementException if this list is empty.
 * @see kotlin.collections.removeLast */
fun <T> MutableList<T>.removeLast(): T

/** Removes the last element from this mutable list and returns that removed element, or returns null if this list is empty.
 * @see kotlin.collections.removeLastOrNull */
fun <T> MutableList<T>.removeLastOrNull(): T?

/** Replaces each element in the list with a result of a transformation specified.
 * @see kotlin.collections.replaceAll */
fun <T> MutableList<T>.replaceAll(transformation: (T) -> T): Unit

/** Retains only elements of this MutableList that match the given predicate.
 * @see kotlin.collections.retainAll */
fun <T> MutableList<T>.retainAll(predicate: (T) -> Boolean): Boolean

/** Reverses elements in the list in-place.
 * @see kotlin.collections.reverse */
fun <T> MutableList<T>.reverse(): Unit

/** Randomly shuffles elements in this list in-place using the specified random instance as the source of randomness.
 * @see kotlin.collections.shuffle */
fun <T> MutableList<T>.shuffle(random: Random): Unit

/** Randomly shuffles elements in this list in-place.
 * @see kotlin.collections.shuffle */
fun <T> MutableList<T>.shuffle(): Unit

/** Sorts elements in the list in-place according to their natural sort order.
 * @see kotlin.collections.sort */
fun <T : Comparable<T>> MutableList<T>.sort(): Unit

/** Use sortWith(comparator) instead.
 * @see kotlin.collections.sort */
fun <T> MutableList<T>.sort(comparator: Comparator<in T>): Unit

/** Use sortWith(Comparator(comparison)) instead.
 * @see kotlin.collections.sort */
fun <T> MutableList<T>.sort(comparison: (T, T) -> Int): Unit

/** Sorts elements in the list in-place according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortBy */
fun <T, R : Comparable<R>> MutableList<T>.sortBy(crossinline selector: (T) -> R?): Unit

/** Sorts elements in the list in-place descending according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortByDescending */
fun <T, R : Comparable<R>> MutableList<T>.sortByDescending(crossinline selector: (T) -> R?): Unit

/** Sorts elements in the list in-place descending according to their natural sort order.
 * @see kotlin.collections.sortDescending */
fun <T : Comparable<T>> MutableList<T>.sortDescending(): Unit

/** Sorts elements in the list in-place according to the order specified with comparator.
 * @see kotlin.collections.sortWith */
fun <T> MutableList<T>.sortWith(comparator: Comparator<in T>): Unit
