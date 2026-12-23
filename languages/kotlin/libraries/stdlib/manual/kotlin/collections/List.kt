package kotlin.collections

/** Returns a reversed read-only view of the original List. All changes made in the original list will be reflected in the reversed one.
 * @see kotlin.collections.asReversed */
fun <T> List<T>.asReversed(): List<T>

/** Searches this list or its range for the provided element using the binary search algorithm. The list is expected to be sorted in ascending order according to the Comparable natural ordering of its elements; otherwise, the result is undefined.
 * @see kotlin.collections.binarySearch */
fun <T : Comparable<T>> List<T?>.binarySearch(element: T?, fromIndex: Int = 0, toIndex: Int = size): Int

/** Searches this list or its range for the provided element using the binary search algorithm. The list is expected to be sorted in ascending order according to the specified comparator; otherwise, the result is undefined.
 * @see kotlin.collections.binarySearch */
fun <T> List<T>.binarySearch(element: T, comparator: Comparator<in T>, fromIndex: Int = 0, toIndex: Int = size): Int

/** Searches this list or its range for an element for which the given comparison function returns zero using the binary search algorithm.
 * @see kotlin.collections.binarySearch */
fun <T> List<T>.binarySearch(fromIndex: Int = 0, toIndex: Int = size, comparison: (T) -> Int): Int

/** Searches this list or its range for an element having the key returned by the specified selector function equal to the provided key value using the binary search algorithm. The list is expected to be sorted into ascending order according to the Comparable natural ordering of keys of its elements; otherwise, the result is undefined.
 * @see kotlin.collections.binarySearchBy */
fun <T, K : Comparable<K>> List<T>.binarySearchBy(key: K?, fromIndex: Int = 0, toIndex: Int = size, crossinline selector: (T) -> K?): Int

/** Returns 1st element from the list.
 * @see kotlin.collections.component1 */
fun <T> List<T>.component1(): T

/** Returns 2nd element from the list.
 * @see kotlin.collections.component2 */
fun <T> List<T>.component2(): T

/** Returns 3rd element from the list.
 * @see kotlin.collections.component3 */
fun <T> List<T>.component3(): T

/** Returns 4th element from the list.
 * @see kotlin.collections.component4 */
fun <T> List<T>.component4(): T

/** Returns 5th element from the list.
 * @see kotlin.collections.component5 */
fun <T> List<T>.component5(): T

/** Returns a list containing all elements except last n elements.
 * @see kotlin.collections.dropLast */
fun <T> List<T>.dropLast(n: Int): List<T>

/** Returns a list containing all elements except last elements that satisfy the given predicate.
 * @see kotlin.collections.dropLastWhile */
fun <T> List<T>.dropLastWhile(predicate: (T) -> Boolean): List<T>

/** Returns an element at the given index or throws an IndexOutOfBoundsException if the index is out of bounds of this list.
 * @see kotlin.collections.elementAt */
fun <T> List<T>.elementAt(index: Int): T

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this list.
 * @see kotlin.collections.elementAtOrElse */
fun <T> List<T>.elementAtOrElse(index: Int, defaultValue: (Int) -> T): T

/** Returns an element at the given index or null if the index is out of bounds of this list.
 * @see kotlin.collections.elementAtOrNull */
fun <T> List<T>.elementAtOrNull(index: Int): T?

/** Returns the last element matching the given predicate, or null if no such element was found.
 * @see kotlin.collections.findLast */
fun <T> List<T>.findLast(predicate: (T) -> Boolean): T?

/** Returns the first element.
 * @see kotlin.collections.first */
fun <T> List<T>.first(): T

/** Returns the first element, or null if the list is empty.
 * @see kotlin.collections.firstOrNull */
fun <T> List<T>.firstOrNull(): T?

/** Accumulates value starting with initial value and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.foldRight */
fun <T, R> List<T>.foldRight(initial: R, operation: (T, acc: R) -> R): R

/** Accumulates value starting with initial value and applying operation from right to left to each element with its index in the original list and current accumulator value.
 * @see kotlin.collections.foldRightIndexed */
fun <T, R> List<T>.foldRightIndexed(initial: R, operation: (index: Int, T, acc: R) -> R): R

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this list.
 * @see kotlin.collections.getOrElse */
fun <T> List<T>.getOrElse(index: Int, defaultValue: (Int) -> T): T

/** Returns an element at the given index or null if the index is out of bounds of this list.
 * @see kotlin.collections.getOrNull */
fun <T> List<T>.getOrNull(index: Int): T?

/** Returns first index of element, or -1 if the list does not contain element.
 * @see kotlin.collections.indexOf */
fun <T> List<T>.indexOf(element: T): Int

/** Returns index of the first element matching the given predicate, or -1 if the list does not contain such element.
 * @see kotlin.collections.indexOfFirst */
fun <T> List<T>.indexOfFirst(predicate: (T) -> Boolean): Int

/** Returns index of the last element matching the given predicate, or -1 if the list does not contain such element.
 * @see kotlin.collections.indexOfLast */
fun <T> List<T>.indexOfLast(predicate: (T) -> Boolean): Int

/** Returns the last element matching the given predicate.
 * @see kotlin.collections.last */
fun <T> List<T>.last(predicate: (T) -> Boolean): T

/** Returns the last element.
 * @see kotlin.collections.last */
fun <T> List<T>.last(): T

/** Returns the index of the last item in the list or -1 if the list is empty.
 * @see kotlin.collections.lastIndex */
val <T> List<T>.lastIndex: Int

/** Returns last index of element, or -1 if the list does not contain element.
 * @see kotlin.collections.lastIndexOf */
fun <T> List<T>.lastIndexOf(element: T): Int

/** Returns the last element matching the given predicate, or null if no such element was found.
 * @see kotlin.collections.lastOrNull */
fun <T> List<T>.lastOrNull(predicate: (T) -> Boolean): T?

/** Returns the last element, or null if the list is empty.
 * @see kotlin.collections.lastOrNull */
fun <T> List<T>.lastOrNull(): T?

/** A generic ordered collection of elements. The interface allows iterating over contained elements, accessing elements by index, checking if a list contains some elements, and searching indices for particular values. Complex operations are built upon this functionality and provided in form of kotlin.collections extension functions. */
interface List<out E> : Collection<E> {
}

/** Returns a view with the JsReadonlyArray methods to consume it in JavaScript as a regular readonly array. Structural changes in the base list are synchronized with the view. */
fun List.asJsReadonlyArrayView(): JsReadonlyArray<E>

/** Checks if the specified element is contained in this collection. */
fun List.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun List.containsAll(elements: Collection<E>): Boolean

/** Returns the element at the specified index in the list. */
fun List.get(index: Int): E

/** Returns the index of the first occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun List.indexOf(element: E): Int

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun List.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun List.iterator(): Iterator<E>

/** Returns the index of the last occurrence of the specified element in the list, or -1 if the specified element is not contained in the list. */
fun List.lastIndexOf(element: E): Int

/** Returns a list iterator over the elements in this list (in proper sequence). */
fun List.listIterator(): ListIterator<E>

/** Returns a list iterator over the elements in this list (in proper sequence), starting at the specified index. */
fun List.listIterator(index: Int): ListIterator<E>

/** Returns the size of the collection. */
val List.size: Int

/** Returns a view of the portion of this list between the specified fromIndex (inclusive) and toIndex (exclusive). The returned list is backed by this list, so non-structural changes in the returned list are reflected in this list, and vice versa. */
fun List.subList(fromIndex: Int, toIndex: Int): List<E>

/** Returns this List if it's not null and the empty list otherwise.
 * @see kotlin.collections.orEmpty */
fun <T> List<T>?.orEmpty(): List<T>

/** Accumulates value starting with the last element and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.reduceRight */
fun <S, T : S> List<T>.reduceRight(operation: (T, acc: S) -> S): S

/** Accumulates value starting with the last element and applying operation from right to left to each element with its index in the original list and current accumulator value.
 * @see kotlin.collections.reduceRightIndexed */
fun <S, T : S> List<T>.reduceRightIndexed(operation: (index: Int, T, acc: S) -> S): S

/** Accumulates value starting with the last element and applying operation from right to left to each element with its index in the original list and current accumulator value.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun <S, T : S> List<T>.reduceRightIndexedOrNull(operation: (index: Int, T, acc: S) -> S): S?

/** Accumulates value starting with the last element and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.reduceRightOrNull */
fun <S, T : S> List<T>.reduceRightOrNull(operation: (T, acc: S) -> S): S?

/** Returns an original collection containing all the non-null elements, throwing an IllegalArgumentException if there are any null elements.
 * @see kotlin.collections.requireNoNulls */
fun <T : Any> List<T?>.requireNoNulls(): List<T>

/** Returns the single element, or throws an exception if the list is empty or has more than one element.
 * @see kotlin.collections.single */
fun <T> List<T>.single(): T

/** Returns single element, or null if the list is empty or has more than one element.
 * @see kotlin.collections.singleOrNull */
fun <T> List<T>.singleOrNull(): T?

/** Returns a list containing elements at indices in the specified indices range.
 * @see kotlin.collections.slice */
fun <T> List<T>.slice(indices: IntRange): List<T>

/** Returns a list containing elements at specified indices.
 * @see kotlin.collections.slice */
fun <T> List<T>.slice(indices: Iterable<Int>): List<T>

/** Returns a list containing last n elements.
 * @see kotlin.collections.takeLast */
fun <T> List<T>.takeLast(n: Int): List<T>

/** Returns a list containing last elements satisfying the given predicate.
 * @see kotlin.collections.takeLastWhile */
fun <T> List<T>.takeLastWhile(predicate: (T) -> Boolean): List<T>
