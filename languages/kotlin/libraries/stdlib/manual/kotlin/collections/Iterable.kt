package kotlin.collections

/** Returns true if all elements match the given predicate.
 * @see kotlin.collections.all */
fun <T> Iterable<T>.all(predicate: (T) -> Boolean): Boolean

/** Returns true if all elements in the collection are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun <T> Iterable<T>.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the collection are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <T, K> Iterable<T>.allDistinctBy(selector: (T) -> K): Boolean

/** Returns true if all elements in the collection are equal to each other.
 * @see kotlin.collections.allEqual */
fun <T> Iterable<T>.allEqual(): Boolean

/** Returns true if all elements in the collection yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <T, K> Iterable<T>.allEqualBy(selector: (T) -> K): Boolean

/** Returns true if at least one element matches the given predicate.
 * @see kotlin.collections.any */
fun <T> Iterable<T>.any(predicate: (T) -> Boolean): Boolean

/** Returns true if collection has at least one element.
 * @see kotlin.collections.any */
fun <T> Iterable<T>.any(): Boolean

/** Returns this collection as an Iterable.
 * @see kotlin.collections.asIterable */
fun <T> Iterable<T>.asIterable(): Iterable<T>

/** Creates a Sequence instance that wraps the original collection returning its elements when being iterated.
 * @see kotlin.collections.asSequence */
fun <T> Iterable<T>.asSequence(): Sequence<T>

/** Returns a Map containing key-value pairs provided by transform function applied to elements of the given collection.
 * @see kotlin.collections.associate */
fun <T, K, V> Iterable<T>.associate(transform: (T) -> Pair<K, V>): Map<K, V>

/** Returns a Map containing the elements from the given collection indexed by the key returned from keySelector function applied to each element.
 * @see kotlin.collections.associateBy */
fun <T, K> Iterable<T>.associateBy(keySelector: (T) -> K): Map<K, T>

/** Returns a Map containing the values provided by valueTransform and indexed by keySelector functions applied to elements of the given collection.
 * @see kotlin.collections.associateBy */
fun <T, K, V> Iterable<T>.associateBy(keySelector: (T) -> K, valueTransform: (T) -> V): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function applied to each element of the given collection and value is the element itself.
 * @see kotlin.collections.associateByTo */
fun <T, K, M : MutableMap<in K, in T>> Iterable<T>.associateByTo(destination: M, keySelector: (T) -> K): M

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function and and value is provided by the valueTransform function applied to elements of the given collection.
 * @see kotlin.collections.associateByTo */
fun <T, K, V, M : MutableMap<in K, in V>> Iterable<T>.associateByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V): M

/** Populates and returns the destination mutable map with key-value pairs provided by transform function applied to each element of the given collection.
 * @see kotlin.collections.associateTo */
fun <T, K, V, M : MutableMap<in K, in V>> Iterable<T>.associateTo(destination: M, transform: (T) -> Pair<K, V>): M

/** Returns a Map where keys are elements from the given collection and values are produced by the valueSelector function applied to each element.
 * @see kotlin.collections.associateWith */
fun <K, V> Iterable<K>.associateWith(valueSelector: (K) -> V): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs for each element of the given collection, where key is the element itself and value is provided by the valueSelector function applied to that key.
 * @see kotlin.collections.associateWithTo */
fun <K, V, M : MutableMap<in K, in V>> Iterable<K>.associateWithTo(destination: M, valueSelector: (K) -> V): M

/** Use `Iterable<Byte>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Iterable<Byte>.average(): Double

/** Use `Iterable<Short>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Iterable<Short>.average(): Double

/** Use `Iterable<Int>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Iterable<Int>.average(): Double

/** Use `Iterable<Long>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Iterable<Long>.average(): Double

/** Use `Iterable<Float>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Iterable<Float>.average(): Double

/** Returns an average value of elements in the collection.
 * @see kotlin.collections.average */
fun Iterable<Double>.average(): Double

/** Splits this collection into a list of lists each not exceeding the given size.
 * @see kotlin.collections.chunked */
fun <T> Iterable<T>.chunked(size: Int): List<List<T>>

/** Splits this collection into several lists each not exceeding the given size and applies the given transform function to an each.
 * @see kotlin.collections.chunked */
fun <T, R> Iterable<T>.chunked(size: Int, transform: (List<T>) -> R): List<R>

/** Returns true if element is found in the collection.
 * @see kotlin.collections.contains */
fun <T> Iterable<T>.contains(element: T): Boolean

/** Returns the number of elements matching the given predicate.
 * @see kotlin.collections.count */
fun <T> Iterable<T>.count(predicate: (T) -> Boolean): Int

/** Use `Iterable<T>.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun <T> Iterable<T>.count(): Int

/** Returns a list containing only distinct elements from the given collection.
 * @see kotlin.collections.distinct */
fun <T> Iterable<T>.distinct(): List<T>

/** Returns a list containing only elements from the given collection having distinct keys returned by the given selector function.
 * @see kotlin.collections.distinctBy */
fun <T, K> Iterable<T>.distinctBy(selector: (T) -> K): List<T>

/** Returns a list containing all elements except first n elements.
 * @see kotlin.collections.drop */
fun <T> Iterable<T>.drop(n: Int): List<T>

/** Returns a list containing all elements except first elements that satisfy the given predicate.
 * @see kotlin.collections.dropWhile */
fun <T> Iterable<T>.dropWhile(predicate: (T) -> Boolean): List<T>

/** Returns an element at the given index or throws an IndexOutOfBoundsException if the index is out of bounds of this collection.
 * @see kotlin.collections.elementAt */
fun <T> Iterable<T>.elementAt(index: Int): T

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this collection.
 * @see kotlin.collections.elementAtOrElse */
fun <T> Iterable<T>.elementAtOrElse(index: Int, defaultValue: (Int) -> T): T

/** Returns an element at the given index or null if the index is out of bounds of this collection.
 * @see kotlin.collections.elementAtOrNull */
fun <T> Iterable<T>.elementAtOrNull(index: Int): T?

/** Returns a list containing only elements matching the given predicate.
 * @see kotlin.collections.filter */
fun <T> Iterable<T>.filter(predicate: (T) -> Boolean): List<T>

/** Returns a list containing only elements matching the given predicate.
 * @see kotlin.collections.filterIndexed */
fun <T> Iterable<T>.filterIndexed(predicate: (index: Int, T) -> Boolean): List<T>

/** Appends all elements matching the given predicate to the given destination.
 * @see kotlin.collections.filterIndexedTo */
fun <T, C : MutableCollection<in T>> Iterable<T>.filterIndexedTo(destination: C, predicate: (index: Int, T) -> Boolean): C

/** Returns a list containing all elements that are instances of specified type parameter R.
 * @see kotlin.collections.filterIsInstance */
fun <reified R> Iterable<*>.filterIsInstance(): List<R>

/** Returns a list containing all elements that are instances of specified class.
 * @see kotlin.collections.filterIsInstance */
fun <R> Iterable<*>.filterIsInstance(klass: Class<R>): List<R>

/** Appends all elements that are instances of specified type parameter R to the given destination.
 * @see kotlin.collections.filterIsInstanceTo */
fun <reified R, C : MutableCollection<in R>> Iterable<*>.filterIsInstanceTo(destination: C): C

/** Appends all elements that are instances of specified class to the given destination.
 * @see kotlin.collections.filterIsInstanceTo */
fun <C : MutableCollection<in R>, R> Iterable<*>.filterIsInstanceTo(destination: C, klass: Class<R>): C

/** Returns a list containing all elements not matching the given predicate.
 * @see kotlin.collections.filterNot */
fun <T> Iterable<T>.filterNot(predicate: (T) -> Boolean): List<T>

/** Returns a list containing all elements that are not null.
 * @see kotlin.collections.filterNotNull */
fun <T : Any> Iterable<T?>.filterNotNull(): List<T>

/** Appends all elements that are not null to the given destination.
 * @see kotlin.collections.filterNotNullTo */
fun <C : MutableCollection<in T>, T : Any> Iterable<T?>.filterNotNullTo(destination: C): C

/** Appends all elements not matching the given predicate to the given destination.
 * @see kotlin.collections.filterNotTo */
fun <T, C : MutableCollection<in T>> Iterable<T>.filterNotTo(destination: C, predicate: (T) -> Boolean): C

/** Appends all elements matching the given predicate to the given destination.
 * @see kotlin.collections.filterTo */
fun <T, C : MutableCollection<in T>> Iterable<T>.filterTo(destination: C, predicate: (T) -> Boolean): C

/** Returns the first element matching the given predicate, or null if no such element was found.
 * @see kotlin.collections.find */
fun <T> Iterable<T>.find(predicate: (T) -> Boolean): T?

/** Use `Iterable<T>.findLast(predicate: (T) -> Boolean)` to obtain `T?`.
 * @see kotlin.collections.findLast */
fun <T> Iterable<T>.findLast(predicate: (T) -> Boolean): T?

/** Returns the first element matching the given predicate.
 * @see kotlin.collections.first */
fun <T> Iterable<T>.first(predicate: (T) -> Boolean): T

/** Returns the first element.
 * @see kotlin.collections.first */
fun <T> Iterable<T>.first(): T

/** Returns the first non-null value produced by transform function being applied to elements of this collection in iteration order, or throws NoSuchElementException if no non-null value was produced.
 * @see kotlin.collections.firstNotNullOf */
fun <T, R : Any> Iterable<T>.firstNotNullOf(transform: (T) -> R?): R

/** Returns the first non-null value produced by transform function being applied to elements of this collection in iteration order, or null if no non-null value was produced.
 * @see kotlin.collections.firstNotNullOfOrNull */
fun <T, R : Any> Iterable<T>.firstNotNullOfOrNull(transform: (T) -> R?): R?

/** Returns the first element matching the given predicate, or null if element was not found.
 * @see kotlin.collections.firstOrNull */
fun <T> Iterable<T>.firstOrNull(predicate: (T) -> Boolean): T?

/** Returns the first element, or null if the collection is empty.
 * @see kotlin.collections.firstOrNull */
fun <T> Iterable<T>.firstOrNull(): T?

/** Returns a single list of all elements yielded from results of transform function being invoked on each element of original collection.
 * @see kotlin.collections.flatMap */
fun <T, R> Iterable<T>.flatMap(transform: (T) -> Iterable<R>): List<R>

/** Returns a single list of all elements yielded from results of transform function being invoked on each element of original collection.
 * @see kotlin.collections.flatMap */
fun <T, R> Iterable<T>.flatMap(transform: (T) -> Sequence<R>): List<R>

/** Use `Iterable<T>.flatMapIndexed(transform: (index: Int, T) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <T, R> Iterable<T>.flatMapIndexed(transform: (index: Int, T) -> Iterable<R>): List<R>

/** Returns a single list of all elements yielded from results of transform function being invoked on each element and its index in the original collection.
 * @see kotlin.collections.flatMapIndexed */
fun <T, R> Iterable<T>.flatMapIndexed(transform: (index: Int, T) -> Sequence<R>): List<R>

/** Use `Iterable<T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Iterable<T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element and its index in the original collection, to the given destination.
 * @see kotlin.collections.flatMapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Iterable<T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Sequence<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element of original collection, to the given destination.
 * @see kotlin.collections.flatMapTo */
fun <T, R, C : MutableCollection<in R>> Iterable<T>.flatMapTo(destination: C, transform: (T) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element of original collection, to the given destination.
 * @see kotlin.collections.flatMapTo */
fun <T, R, C : MutableCollection<in R>> Iterable<T>.flatMapTo(destination: C, transform: (T) -> Sequence<R>): C

/** Returns a single list of all elements from all collections in the given collection.
 * @see kotlin.collections.flatten */
fun <T> Iterable<Iterable<T>>.flatten(): List<T>

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.fold */
fun <T, R> Iterable<T>.fold(initial: R, operation: (acc: R, T) -> R): R

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element with its index in the original collection.
 * @see kotlin.collections.foldIndexed */
fun <T, R> Iterable<T>.foldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): R

/** Performs the given action on each element.
 * @see kotlin.collections.forEach */
fun <T> Iterable<T>.forEach(action: (T) -> Unit): Unit

/** Performs the given action on each element, providing sequential index with the element.
 * @see kotlin.collections.forEachIndexed */
fun <T> Iterable<T>.forEachIndexed(action: (index: Int, T) -> Unit): Unit

/** Groups elements of the original collection by the key returned by the given keySelector function applied to each element and returns a map where each group key is associated with a list of corresponding elements.
 * @see kotlin.collections.groupBy */
fun <T, K> Iterable<T>.groupBy(keySelector: (T) -> K): Map<K, List<T>>

/** Groups values returned by the valueTransform function applied to each element of the original collection by the key returned by the given keySelector function applied to the element and returns a map where each group key is associated with a list of corresponding values.
 * @see kotlin.collections.groupBy */
fun <T, K, V> Iterable<T>.groupBy(keySelector: (T) -> K, valueTransform: (T) -> V): Map<K, List<V>>

/** Groups elements of the original collection by the key returned by the given keySelector function applied to each element and puts to the destination map each group key associated with a list of corresponding elements.
 * @see kotlin.collections.groupByTo */
fun <T, K, M : MutableMap<in K, MutableList<T>>> Iterable<T>.groupByTo(destination: M, keySelector: (T) -> K): M

/** Groups values returned by the valueTransform function applied to each element of the original collection by the key returned by the given keySelector function applied to the element and puts to the destination map each group key associated with a list of corresponding values.
 * @see kotlin.collections.groupByTo */
fun <T, K, V, M : MutableMap<in K, MutableList<V>>> Iterable<T>.groupByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V): M

/** Creates a Grouping source from a collection to be used later with one of group-and-fold operations using the specified keySelector function to extract a key from each element.
 * @see kotlin.collections.groupingBy */
fun <T, K> Iterable<T>.groupingBy(crossinline keySelector: (T) -> K): Grouping<T, K>

/** Returns first index of element, or -1 if the collection does not contain element.
 * @see kotlin.collections.indexOf */
fun <T> Iterable<T>.indexOf(element: T): Int

/** Returns index of the first element matching the given predicate, or -1 if the collection does not contain such element.
 * @see kotlin.collections.indexOfFirst */
fun <T> Iterable<T>.indexOfFirst(predicate: (T) -> Boolean): Int

/** Returns index of the last element matching the given predicate, or -1 if the collection does not contain such element.
 * @see kotlin.collections.indexOfLast */
fun <T> Iterable<T>.indexOfLast(predicate: (T) -> Boolean): Int

/** Returns a set containing elements of this collection that are also contained in the specified other collection.
 * @see kotlin.collections.intersect */
fun <T> Iterable<T>.intersect(other: Iterable<T>): Set<T>

/** Returns true if each element in the collection is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun <T : Comparable<T>> Iterable<T>.isSorted(): Boolean

/** Returns true if each element in the collection yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <T, R : Comparable<R>> Iterable<T>.isSortedBy(selector: (T) -> R?): Boolean

/** Returns true if each element in the collection yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <T, R : Comparable<R>> Iterable<T>.isSortedByDescending(selector: (T) -> R?): Boolean

/** Returns true if each element in the collection is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun <T : Comparable<T>> Iterable<T>.isSortedDescending(): Boolean

/** Returns true if each element in the collection is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun <T> Iterable<T>.isSortedWith(comparator: Comparator<in T>): Boolean

/** Classes that inherit from this interface can be represented as a sequence of elements that can be iterated over. */
interface Iterable<out T> {
}

/** Returns an iterator over the elements of this object. */
fun Iterable.iterator(): Iterator<T>

/** Appends the string from all the elements separated using separator and using the given prefix and postfix if supplied.
 * @see kotlin.collections.joinTo */
fun <T, A : Appendable> Iterable<T>.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null): A

/** Creates a string from all the elements separated using separator and using the given prefix and postfix if supplied.
 * @see kotlin.collections.joinToString */
fun <T> Iterable<T>.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null): String

/** Use `Iterable<T>.last(predicate: (T) -> Boolean)` to obtain `T`.
 * @see kotlin.collections.last */
fun <T> Iterable<T>.last(predicate: (T) -> Boolean): T

/** Returns the last element.
 * @see kotlin.collections.last */
fun <T> Iterable<T>.last(): T

/** Returns last index of element, or -1 if the collection does not contain element.
 * @see kotlin.collections.lastIndexOf */
fun <T> Iterable<T>.lastIndexOf(element: T): Int

/** Use `Iterable<T>.lastOrNull(predicate: (T) -> Boolean)` to obtain `T?`.
 * @see kotlin.collections.lastOrNull */
fun <T> Iterable<T>.lastOrNull(predicate: (T) -> Boolean): T?

/** Returns the last element, or null if the collection is empty.
 * @see kotlin.collections.lastOrNull */
fun <T> Iterable<T>.lastOrNull(): T?

/** Returns a list containing the results of applying the given transform function to each element in the original collection.
 * @see kotlin.collections.map */
fun <T, R> Iterable<T>.map(transform: (T) -> R): List<R>

/** Returns a list containing the results of applying the given transform function to each element and its index in the original collection.
 * @see kotlin.collections.mapIndexed */
fun <T, R> Iterable<T>.mapIndexed(transform: (index: Int, T) -> R): List<R>

/** Returns a list containing only the non-null results of applying the given transform function to each element and its index in the original collection.
 * @see kotlin.collections.mapIndexedNotNull */
fun <T, R : Any> Iterable<T>.mapIndexedNotNull(transform: (index: Int, T) -> R?): List<R>

/** Applies the given transform function to each element and its index in the original collection and appends only the non-null results to the given destination.
 * @see kotlin.collections.mapIndexedNotNullTo */
fun <T, R : Any, C : MutableCollection<in R>> Iterable<T>.mapIndexedNotNullTo(destination: C, transform: (index: Int, T) -> R?): C

/** Applies the given transform function to each element and its index in the original collection and appends the results to the given destination.
 * @see kotlin.collections.mapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Iterable<T>.mapIndexedTo(destination: C, transform: (index: Int, T) -> R): C

/** Returns a list containing only the non-null results of applying the given transform function to each element in the original collection.
 * @see kotlin.collections.mapNotNull */
fun <T, R : Any> Iterable<T>.mapNotNull(transform: (T) -> R?): List<R>

/** Applies the given transform function to each element in the original collection and appends only the non-null results to the given destination.
 * @see kotlin.collections.mapNotNullTo */
fun <T, R : Any, C : MutableCollection<in R>> Iterable<T>.mapNotNullTo(destination: C, transform: (T) -> R?): C

/** Applies the given transform function to each element of the original collection and appends the results to the given destination.
 * @see kotlin.collections.mapTo */
fun <T, R, C : MutableCollection<in R>> Iterable<T>.mapTo(destination: C, transform: (T) -> R): C

/** Use `Iterable<Double>.max()` to obtain `Double`.
 * @see kotlin.collections.max */
fun Iterable<Double>.max(): Double

/** Returns the largest element.
 * @see kotlin.collections.max */
fun Iterable<Float>.max(): Float

/** Returns the largest element.
 * @see kotlin.collections.max */
fun <T : Comparable<T>> Iterable<T>.max(): T

/** Use `Iterable<Double>.max()` to obtain `Double?`.
 * @see kotlin.collections.max */
fun Iterable<Double>.max(): Double?

/** Warning since 1.4
 * @see kotlin.collections.max */
fun Iterable<Float>.max(): Float?

/** Warning since 1.4
 * @see kotlin.collections.max */
fun <T : Comparable<T>> Iterable<T>.max(): T?

/** Returns the first element yielding the largest value of the given selector function.
 * @see kotlin.collections.maxBy */
fun <T, R : Comparable<R>> Iterable<T>.maxBy(selector: (T) -> R): T

/** Use `Iterable<T>.maxBy(selector: (T) -> R)` to obtain `T?`.
 * @see kotlin.collections.maxBy */
fun <T, R : Comparable<R>> Iterable<T>.maxBy(selector: (T) -> R): T?

/** Returns the first element yielding the largest value of the given selector function or null if there are no elements.
 * @see kotlin.collections.maxByOrNull */
fun <T, R : Comparable<R>> Iterable<T>.maxByOrNull(selector: (T) -> R): T?

/** Use `Iterable<T>.maxOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun <T> Iterable<T>.maxOf(selector: (T) -> Double): Double

/** Returns the largest value among all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.maxOf */
fun <T> Iterable<T>.maxOf(selector: (T) -> Float): Float

/** Returns the largest value among all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.maxOf */
fun <T, R : Comparable<R>> Iterable<T>.maxOf(selector: (T) -> R): R

/** Use `Iterable<T>.maxOfOrNull(selector: (T) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun <T> Iterable<T>.maxOfOrNull(selector: (T) -> Double): Double?

/** Returns the largest value among all values produced by selector function applied to each element in the collection or null if the collection is empty.
 * @see kotlin.collections.maxOfOrNull */
fun <T> Iterable<T>.maxOfOrNull(selector: (T) -> Float): Float?

/** Returns the largest value among all values produced by selector function applied to each element in the collection or null if the collection is empty.
 * @see kotlin.collections.maxOfOrNull */
fun <T, R : Comparable<R>> Iterable<T>.maxOfOrNull(selector: (T) -> R): R?

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.maxOfWith */
fun <T, R> Iterable<T>.maxOfWith(comparator: Comparator<in R>, selector: (T) -> R): R

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the collection or null if the collection is empty.
 * @see kotlin.collections.maxOfWithOrNull */
fun <T, R> Iterable<T>.maxOfWithOrNull(comparator: Comparator<in R>, selector: (T) -> R): R?

/** Use `Iterable<Double>.maxOrNull()` to obtain `Double?`.
 * @see kotlin.collections.maxOrNull */
fun Iterable<Double>.maxOrNull(): Double?

/** Returns the largest element or null if the collection is empty.
 * @see kotlin.collections.maxOrNull */
fun Iterable<Float>.maxOrNull(): Float?

/** Returns the largest element or null if the collection is empty.
 * @see kotlin.collections.maxOrNull */
fun <T : Comparable<T>> Iterable<T>.maxOrNull(): T?

/** Returns the first element having the largest value according to the provided comparator.
 * @see kotlin.collections.maxWith */
fun <T> Iterable<T>.maxWith(comparator: Comparator<in T>): T

/** Use `Iterable<T>.maxWith(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.maxWith */
fun <T> Iterable<T>.maxWith(comparator: Comparator<in T>): T?

/** Use `Iterable<T>.maxWithOrNull(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.maxWithOrNull */
fun <T> Iterable<T>.maxWithOrNull(comparator: Comparator<in T>): T?

/** Use `Iterable<Double>.min()` to obtain `Double`.
 * @see kotlin.collections.min */
fun Iterable<Double>.min(): Double

/** Returns the smallest element.
 * @see kotlin.collections.min */
fun Iterable<Float>.min(): Float

/** Returns the smallest element.
 * @see kotlin.collections.min */
fun <T : Comparable<T>> Iterable<T>.min(): T

/** Use `Iterable<Double>.min()` to obtain `Double?`.
 * @see kotlin.collections.min */
fun Iterable<Double>.min(): Double?

/** Warning since 1.4
 * @see kotlin.collections.min */
fun Iterable<Float>.min(): Float?

/** Warning since 1.4
 * @see kotlin.collections.min */
fun <T : Comparable<T>> Iterable<T>.min(): T?

/** Returns the first element yielding the smallest value of the given selector function.
 * @see kotlin.collections.minBy */
fun <T, R : Comparable<R>> Iterable<T>.minBy(selector: (T) -> R): T

/** Use `Iterable<T>.minBy(selector: (T) -> R)` to obtain `T?`.
 * @see kotlin.collections.minBy */
fun <T, R : Comparable<R>> Iterable<T>.minBy(selector: (T) -> R): T?

/** Returns the first element yielding the smallest value of the given selector function or null if there are no elements.
 * @see kotlin.collections.minByOrNull */
fun <T, R : Comparable<R>> Iterable<T>.minByOrNull(selector: (T) -> R): T?

/** Use `Iterable<T>.minOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun <T> Iterable<T>.minOf(selector: (T) -> Double): Double

/** Returns the smallest value among all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.minOf */
fun <T> Iterable<T>.minOf(selector: (T) -> Float): Float

/** Returns the smallest value among all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.minOf */
fun <T, R : Comparable<R>> Iterable<T>.minOf(selector: (T) -> R): R

/** Use `Iterable<T>.minOfOrNull(selector: (T) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun <T> Iterable<T>.minOfOrNull(selector: (T) -> Double): Double?

/** Returns the smallest value among all values produced by selector function applied to each element in the collection or null if the collection is empty.
 * @see kotlin.collections.minOfOrNull */
fun <T> Iterable<T>.minOfOrNull(selector: (T) -> Float): Float?

/** Returns the smallest value among all values produced by selector function applied to each element in the collection or null if the collection is empty.
 * @see kotlin.collections.minOfOrNull */
fun <T, R : Comparable<R>> Iterable<T>.minOfOrNull(selector: (T) -> R): R?

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.minOfWith */
fun <T, R> Iterable<T>.minOfWith(comparator: Comparator<in R>, selector: (T) -> R): R

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the collection or null if the collection is empty.
 * @see kotlin.collections.minOfWithOrNull */
fun <T, R> Iterable<T>.minOfWithOrNull(comparator: Comparator<in R>, selector: (T) -> R): R?

/** Use `Iterable<Double>.minOrNull()` to obtain `Double?`.
 * @see kotlin.collections.minOrNull */
fun Iterable<Double>.minOrNull(): Double?

/** Returns the smallest element or null if the collection is empty.
 * @see kotlin.collections.minOrNull */
fun Iterable<Float>.minOrNull(): Float?

/** Returns the smallest element or null if the collection is empty.
 * @see kotlin.collections.minOrNull */
fun <T : Comparable<T>> Iterable<T>.minOrNull(): T?

/** Returns a list containing all elements of the original collection without the first occurrence of the given element.
 * @see kotlin.collections.minus */
fun <T> Iterable<T>.minus(element: T): List<T>

/** Returns a list containing all elements of the original collection except the elements contained in the given elements array.
 * @see kotlin.collections.minus */
fun <T> Iterable<T>.minus(elements: Array<out T>): List<T>

/** Returns a list containing all elements of the original collection except the elements contained in the given elements collection.
 * @see kotlin.collections.minus */
fun <T> Iterable<T>.minus(elements: Iterable<T>): List<T>

/** Returns a list containing all elements of the original collection except the elements contained in the given elements sequence.
 * @see kotlin.collections.minus */
fun <T> Iterable<T>.minus(elements: Sequence<T>): List<T>

/** Returns a list containing all elements of the original collection without the first occurrence of the given element.
 * @see kotlin.collections.minusElement */
fun <T> Iterable<T>.minusElement(element: T): List<T>

/** Returns the first element having the smallest value according to the provided comparator.
 * @see kotlin.collections.minWith */
fun <T> Iterable<T>.minWith(comparator: Comparator<in T>): T

/** Use `Iterable<T>.minWith(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.minWith */
fun <T> Iterable<T>.minWith(comparator: Comparator<in T>): T?

/** Use `Iterable<T>.minWithOrNull(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.minWithOrNull */
fun <T> Iterable<T>.minWithOrNull(comparator: Comparator<in T>): T?

/** Returns true if no elements match the given predicate.
 * @see kotlin.collections.none */
fun <T> Iterable<T>.none(predicate: (T) -> Boolean): Boolean

/** Returns true if the collection has no elements.
 * @see kotlin.collections.none */
fun <T> Iterable<T>.none(): Boolean

/** Splits the original collection into a pair of lists, where first list contains elements for which predicate yielded true, while second list contains elements for which predicate yielded false.
 * @see kotlin.collections.partition */
fun <T> Iterable<T>.partition(predicate: (T) -> Boolean): Pair<List<T>, List<T>>

/** Use `Iterable<T>.plus(element: T)` to obtain `List<T>`.
 * @see kotlin.collections.plus */
fun <T> Iterable<T>.plus(element: T): List<T>

/** Use `Iterable<T>.plus(elements: Array<out T>)` to obtain `List<T>`.
 * @see kotlin.collections.plus */
fun <T> Iterable<T>.plus(elements: Array<out T>): List<T>

/** Use `Iterable<T>.plus(elements: Iterable<T>)` to obtain `List<T>`.
 * @see kotlin.collections.plus */
fun <T> Iterable<T>.plus(elements: Iterable<T>): List<T>

/** Use `Iterable<T>.plus(elements: Sequence<T>)` to obtain `List<T>`.
 * @see kotlin.collections.plus */
fun <T> Iterable<T>.plus(elements: Sequence<T>): List<T>

/** Use `Iterable<T>.plusElement(element: T)` to obtain `List<T>`.
 * @see kotlin.collections.plusElement */
fun <T> Iterable<T>.plusElement(element: T): List<T>

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.reduce */
fun <S, T : S> Iterable<T>.reduce(operation: (acc: S, T) -> S): S

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element with its index in the original collection.
 * @see kotlin.collections.reduceIndexed */
fun <S, T : S> Iterable<T>.reduceIndexed(operation: (index: Int, acc: S, T) -> S): S

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element with its index in the original collection.
 * @see kotlin.collections.reduceIndexedOrNull */
fun <S, T : S> Iterable<T>.reduceIndexedOrNull(operation: (index: Int, acc: S, T) -> S): S?

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.reduceOrNull */
fun <S, T : S> Iterable<T>.reduceOrNull(operation: (acc: S, T) -> S): S?

/** Use `Iterable<T?>.requireNoNulls()` to obtain `Iterable<T>`.
 * @see kotlin.collections.requireNoNulls */
fun <T : Any> Iterable<T?>.requireNoNulls(): Iterable<T>

/** Returns a list with elements in reversed order.
 * @see kotlin.collections.reversed */
fun <T> Iterable<T>.reversed(): List<T>

/** Use `Iterable<T>.runningFold(initial: R, operation: (acc: R, T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <T, R> Iterable<T>.runningFold(initial: R, operation: (acc: R, T) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element, its index in the original collection and current accumulator value that starts with initial value.
 * @see kotlin.collections.runningFoldIndexed */
fun <T, R> Iterable<T>.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with the first element of this collection.
 * @see kotlin.collections.runningReduce */
fun <S, T : S> Iterable<T>.runningReduce(operation: (acc: S, T) -> S): List<S>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element, its index in the original collection and current accumulator value that starts with the first element of this collection.
 * @see kotlin.collections.runningReduceIndexed */
fun <S, T : S> Iterable<T>.runningReduceIndexed(operation: (index: Int, acc: S, T) -> S): List<S>

/** Use `Iterable<T>.scan(initial: R, operation: (acc: R, T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <T, R> Iterable<T>.scan(initial: R, operation: (acc: R, T) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element, its index in the original collection and current accumulator value that starts with initial value.
 * @see kotlin.collections.scanIndexed */
fun <T, R> Iterable<T>.scanIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): List<R>

/** Returns a new list with the elements of this list randomly shuffled using the specified random instance as the source of randomness.
 * @see kotlin.collections.shuffled */
fun <T> Iterable<T>.shuffled(random: Random): List<T>

/** Returns a new list with the elements of this collection randomly shuffled.
 * @see kotlin.collections.shuffled */
fun <T> Iterable<T>.shuffled(): List<T>

/** Returns the single element matching the given predicate, or throws exception if there is no or more than one matching element.
 * @see kotlin.collections.single */
fun <T> Iterable<T>.single(predicate: (T) -> Boolean): T

/** Returns the single element, or throws an exception if the collection is empty or has more than one element.
 * @see kotlin.collections.single */
fun <T> Iterable<T>.single(): T

/** Returns the single element matching the given predicate, or null if element was not found or more than one element was found.
 * @see kotlin.collections.singleOrNull */
fun <T> Iterable<T>.singleOrNull(predicate: (T) -> Boolean): T?

/** Returns single element, or null if the collection is empty or has more than one element.
 * @see kotlin.collections.singleOrNull */
fun <T> Iterable<T>.singleOrNull(): T?

/** Returns a list of all elements sorted according to their natural sort order.
 * @see kotlin.collections.sorted */
fun <T : Comparable<T>> Iterable<T>.sorted(): List<T>

/** Returns a list of all elements sorted according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortedBy */
fun <T, R : Comparable<R>> Iterable<T>.sortedBy(crossinline selector: (T) -> R?): List<T>

/** Returns a list of all elements sorted descending according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortedByDescending */
fun <T, R : Comparable<R>> Iterable<T>.sortedByDescending(crossinline selector: (T) -> R?): List<T>

/** Returns a list of all elements sorted descending according to their natural sort order.
 * @see kotlin.collections.sortedDescending */
fun <T : Comparable<T>> Iterable<T>.sortedDescending(): List<T>

/** Returns a list of all elements sorted according to the specified comparator.
 * @see kotlin.collections.sortedWith */
fun <T> Iterable<T>.sortedWith(comparator: Comparator<in T>): List<T>

/** Returns a set containing all elements that are contained by this collection and not contained by the specified collection.
 * @see kotlin.collections.subtract */
fun <T> Iterable<T>.subtract(other: Iterable<T>): Set<T>

/** Use `Iterable<Byte>.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun Iterable<Byte>.sum(): Int

/** Use `Iterable<Short>.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun Iterable<Short>.sum(): Int

/** Use `Iterable<Int>.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun Iterable<Int>.sum(): Int

/** Use `Iterable<Long>.sum()` to obtain `Long`.
 * @see kotlin.collections.sum */
fun Iterable<Long>.sum(): Long

/** Use `Iterable<Float>.sum()` to obtain `Float`.
 * @see kotlin.collections.sum */
fun Iterable<Float>.sum(): Float

/** Returns the sum of all elements in the collection.
 * @see kotlin.collections.sum */
fun Iterable<Double>.sum(): Double

/** Use `Iterable<UInt>.sum()` to obtain `UInt`.
 * @see kotlin.collections.sum */
fun Iterable<UInt>.sum(): UInt

/** Use `Iterable<ULong>.sum()` to obtain `ULong`.
 * @see kotlin.collections.sum */
fun Iterable<ULong>.sum(): ULong

/** Use `Iterable<UByte>.sum()` to obtain `UInt`.
 * @see kotlin.collections.sum */
fun Iterable<UByte>.sum(): UInt

/** Returns the sum of all elements in the collection.
 * @see kotlin.collections.sum */
fun Iterable<UShort>.sum(): UInt

/** Warning since 1.5
 * @see kotlin.collections.sumBy */
fun <T> Iterable<T>.sumBy(selector: (T) -> Int): Int

/** Warning since 1.5
 * @see kotlin.collections.sumByDouble */
fun <T> Iterable<T>.sumByDouble(selector: (T) -> Double): Double

/** Use `Iterable<T>.sumOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun <T> Iterable<T>.sumOf(selector: (T) -> Double): Double

/** Use `Iterable<T>.sumOf(selector: (T) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun <T> Iterable<T>.sumOf(selector: (T) -> Int): Int

/** Returns the sum of all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.sumOf */
fun <T> Iterable<T>.sumOf(selector: (T) -> Long): Long

/** Use `Iterable<T>.sumOf(selector: (T) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun <T> Iterable<T>.sumOf(selector: (T) -> UInt): UInt

/** Returns the sum of all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.sumOf */
fun <T> Iterable<T>.sumOf(selector: (T) -> ULong): ULong

/** Use `Iterable<T>.sumOf(selector: (T) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun <T> Iterable<T>.sumOf(selector: (T) -> BigDecimal): BigDecimal

/** Returns the sum of all values produced by selector function applied to each element in the collection.
 * @see kotlin.collections.sumOf */
fun <T> Iterable<T>.sumOf(selector: (T) -> BigInteger): BigInteger

/** Returns a list containing first n elements.
 * @see kotlin.collections.take */
fun <T> Iterable<T>.take(n: Int): List<T>

/** Returns a list containing first elements satisfying the given predicate.
 * @see kotlin.collections.takeWhile */
fun <T> Iterable<T>.takeWhile(predicate: (T) -> Boolean): List<T>

/** Appends all elements to the given destination collection.
 * @see kotlin.collections.toCollection */
fun <T, C : MutableCollection<in T>> Iterable<T>.toCollection(destination: C): C

/** Returns a new HashSet of all elements.
 * @see kotlin.collections.toHashSet */
fun <T> Iterable<T>.toHashSet(): HashSet<T>

/** Returns a List containing all elements.
 * @see kotlin.collections.toList */
fun <T> Iterable<T>.toList(): List<T>

/** Returns a new map containing all key-value pairs from the given collection of pairs.
 * @see kotlin.collections.toMap */
fun <K, V> Iterable<Pair<K, V>>.toMap(): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs from the given collection of pairs.
 * @see kotlin.collections.toMap */
fun <K, V, M : MutableMap<in K, in V>> Iterable<Pair<K, V>>.toMap(destination: M): M

/** Use `Iterable<T>.toMutableList()` to obtain `MutableList<T>`.
 * @see kotlin.collections.toMutableList */
fun <T> Iterable<T>.toMutableList(): MutableList<T>

/** Returns a new MutableSet containing all distinct elements from the given collection.
 * @see kotlin.collections.toMutableSet */
fun <T> Iterable<T>.toMutableSet(): MutableSet<T>

/** Returns a Set of all elements.
 * @see kotlin.collections.toSet */
fun <T> Iterable<T>.toSet(): Set<T>

/** Returns a new SortedSet of all elements.
 * @see kotlin.collections.toSortedSet */
fun <T : Comparable<T>> Iterable<T>.toSortedSet(): SortedSet<T>

/** Returns a new SortedSet of all elements.
 * @see kotlin.collections.toSortedSet */
fun <T> Iterable<T>.toSortedSet(comparator: Comparator<in T>): SortedSet<T>

/** Returns a set containing all distinct elements from both collections.
 * @see kotlin.collections.union */
fun <T> Iterable<T>.union(other: Iterable<T>): Set<T>

/** Returns a pair of lists, where first list is built from the first values of each pair from this collection, second list is built from the second values of each pair from this collection.
 * @see kotlin.collections.unzip */
fun <T, R> Iterable<Pair<T, R>>.unzip(): Pair<List<T>, List<R>>

/** Returns a list of snapshots of the window of the given size sliding along this collection with the given step, where each snapshot is a list.
 * @see kotlin.collections.windowed */
fun <T> Iterable<T>.windowed(size: Int, step: Int = 1, partialWindows: Boolean = false): List<List<T>>

/** Returns a list of results of applying the given transform function to an each list representing a view over the window of the given size sliding along this collection with the given step.
 * @see kotlin.collections.windowed */
fun <T, R> Iterable<T>.windowed(size: Int, step: Int = 1, partialWindows: Boolean = false, transform: (List<T>) -> R): List<R>

/** Returns a lazy Iterable that wraps each element of the original collection into an IndexedValue containing the index of that element and the element itself.
 * @see kotlin.collections.withIndex */
fun <T> Iterable<T>.withIndex(): Iterable<IndexedValue<T>>

/** Returns a list of pairs built from the elements of this collection and the other array with the same index. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <T, R> Iterable<T>.zip(other: Array<out R>): List<Pair<T, R>>

/** Returns a list of values built from the elements of this collection and the other array with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <T, R, V> Iterable<T>.zip(other: Array<out R>, transform: (a: T, b: R) -> V): List<V>

/** Returns a list of pairs built from the elements of this collection and other collection with the same index. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <T, R> Iterable<T>.zip(other: Iterable<R>): List<Pair<T, R>>

/** Returns a list of values built from the elements of this collection and the other collection with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <T, R, V> Iterable<T>.zip(other: Iterable<R>, transform: (a: T, b: R) -> V): List<V>

/** Returns a list of pairs of each two adjacent elements in this collection.
 * @see kotlin.collections.zipWithNext */
fun <T> Iterable<T>.zipWithNext(): List<Pair<T, T>>

/** Returns a list containing the results of applying the given transform function to an each pair of two adjacent elements in this collection.
 * @see kotlin.collections.zipWithNext */
fun <T, R> Iterable<T>.zipWithNext(transform: (a: T, b: T) -> R): List<R>
