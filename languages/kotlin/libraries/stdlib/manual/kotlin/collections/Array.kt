package kotlin.collections

/** Use `Array<out T>.all(predicate: (T) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun <T> Array<out T>.all(predicate: (T) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun <T> Array<out T>.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <T, K> Array<out T>.allDistinctBy(selector: (T) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun <T> Array<out T>.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <T, K> Array<out T>.allEqualBy(selector: (T) -> K): Boolean

/** Use `Array<out T>.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun <T> Array<out T>.any(): Boolean

/** Use `Array<out T>.any(predicate: (T) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun <T> Array<out T>.any(predicate: (T) -> Boolean): Boolean

/** Use `Array<out T>.asIterable()` to obtain `Iterable<T>`.
 * @see kotlin.collections.asIterable */
fun <T> Array<out T>.asIterable(): Iterable<T>

/** Use `Array<out T>.asList()` to obtain `List<T>`.
 * @see kotlin.collections.asList */
fun <T> Array<out T>.asList(): List<T>

/** Use `Array<out T>.asSequence()` to obtain `Sequence<T>`.
 * @see kotlin.collections.asSequence */
fun <T> Array<out T>.asSequence(): Sequence<T>

/** Use `Array<out T>.associate(transform: (T) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <T, K, V> Array<out T>.associate(transform: (T) -> Pair<K, V>): Map<K, V>

/** Use `Array<out T>.associateBy(keySelector: (T) -> K)` to obtain `Map<K, T>`.
 * @see kotlin.collections.associateBy */
fun <T, K> Array<out T>.associateBy(keySelector: (T) -> K): Map<K, T>

/** Use `Array<out T>.associateBy(keySelector: (T) -> K, valueTransform: (T) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <T, K, V> Array<out T>.associateBy(keySelector: (T) -> K, valueTransform: (T) -> V): Map<K, V>

/** Use `Array<out T>.associateByTo(destination: M, keySelector: (T) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <T, K, M : MutableMap<in K, in T>> Array<out T>.associateByTo(destination: M, keySelector: (T) -> K): M

/** Use `Array<out T>.associateByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <T, K, V, M : MutableMap<in K, in V>> Array<out T>.associateByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V): M

/** Use `Array<out T>.associateTo(destination: M, transform: (T) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <T, K, V, M : MutableMap<in K, in V>> Array<out T>.associateTo(destination: M, transform: (T) -> Pair<K, V>): M

/** Use `Array<out K>.associateWith(valueSelector: (K) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateWith */
fun <K, V> Array<out K>.associateWith(valueSelector: (K) -> V): Map<K, V>

/** Use `Array<out K>.associateWithTo(destination: M, valueSelector: (K) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <K, V, M : MutableMap<in K, in V>> Array<out K>.associateWithTo(destination: M, valueSelector: (K) -> V): M

/** Use `Array<out Byte>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Array<out Byte>.average(): Double

/** Use `Array<out Short>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Array<out Short>.average(): Double

/** Use `Array<out Int>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Array<out Int>.average(): Double

/** Use `Array<out Long>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Array<out Long>.average(): Double

/** Use `Array<out Float>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Array<out Float>.average(): Double

/** Use `Array<out Double>.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun Array<out Double>.average(): Double

/** Searches the array or the range of the array for the provided element using the binary search algorithm. The array is expected to be sorted according to the specified comparator, otherwise the result is undefined.
 * @see kotlin.collections.binarySearch */
fun <T> Array<out T>.binarySearch(element: T, comparator: Comparator<in T>, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `Array<out T>.binarySearch(element: T, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun <T> Array<out T>.binarySearch(element: T, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `Array<out T>.component1()` to obtain `T`.
 * @see kotlin.collections.component1 */
fun <T> Array<out T>.component1(): T

/** Use `Array<out T>.component2()` to obtain `T`.
 * @see kotlin.collections.component2 */
fun <T> Array<out T>.component2(): T

/** Use `Array<out T>.component3()` to obtain `T`.
 * @see kotlin.collections.component3 */
fun <T> Array<out T>.component3(): T

/** Use `Array<out T>.component4()` to obtain `T`.
 * @see kotlin.collections.component4 */
fun <T> Array<out T>.component4(): T

/** Use `Array<out T>.component5()` to obtain `T`.
 * @see kotlin.collections.component5 */
fun <T> Array<out T>.component5(): T

/** Use `Array<out T>.contains(element: T)` to obtain `Boolean`.
 * @see kotlin.collections.contains */
fun <T> Array<out T>.contains(element: T): Boolean

/** Checks if the two specified arrays are deeply equal to one another.
 * @see kotlin.collections.contentDeepEquals */
fun <T> Array<out T>.contentDeepEquals(other: Array<out T>): Boolean

/** Checks if the two specified arrays are deeply equal to one another.
 * @see kotlin.collections.contentDeepEquals */
fun <T> Array<out T>?.contentDeepEquals(other: Array<out T>?): Boolean

/** Returns a hash code based on the contents of this array as if it is List. Nested arrays are treated as lists too.
 * @see kotlin.collections.contentDeepHashCode */
fun <T> Array<out T>.contentDeepHashCode(): Int

/** Returns a hash code based on the contents of this array as if it is List. Nested arrays are treated as lists too.
 * @see kotlin.collections.contentDeepHashCode */
fun <T> Array<out T>?.contentDeepHashCode(): Int

/** Returns a string representation of the contents of this array as if it is a List. Nested arrays are treated as lists too.
 * @see kotlin.collections.contentDeepToString */
fun <T> Array<out T>.contentDeepToString(): String

/** Returns a string representation of the contents of this array as if it is a List. Nested arrays are treated as lists too.
 * @see kotlin.collections.contentDeepToString */
fun <T> Array<out T>?.contentDeepToString(): String

/** Checks if the two specified arrays are structurally equal to one another.
 * @see kotlin.collections.contentEquals */
fun <T> Array<out T>?.contentEquals(other: Array<out T>?): Boolean

/** Use `Array<out T>?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun <T> Array<out T>?.contentHashCode(): Int

/** Use `Array<out T>?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun <T> Array<out T>?.contentToString(): String

/** Use `Array<out T>.copyInto(destination: Array<T>, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `Array<T>`.
 * @see kotlin.collections.copyInto */
fun <T> Array<out T>.copyInto(destination: Array<T>, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): Array<T>

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun <T> Array<T>.copyOf(newSize: Int, init: (Int) -> T): Array<T>

/** Use `Array<T>.copyOf()` to obtain `Array<T>`.
 * @see kotlin.collections.copyOf */
fun <T> Array<T>.copyOf(): Array<T>

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with null values if necessary.
 * @see kotlin.collections.copyOf */
fun <T> Array<T>.copyOf(newSize: Int): Array<T?>

/** Use `Array<out T>.copyOf()` to obtain `Array<T>`.
 * @see kotlin.collections.copyOf */
fun <T> Array<out T>.copyOf(): Array<T>

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with null values if necessary.
 * @see kotlin.collections.copyOf */
fun <T> Array<out T>.copyOf(newSize: Int): Array<T?>

/** Use `Array<T>.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `Array<T>`.
 * @see kotlin.collections.copyOfRange */
fun <T> Array<T>.copyOfRange(fromIndex: Int, toIndex: Int): Array<T>

/** Use `Array<out T>.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `Array<T>`.
 * @see kotlin.collections.copyOfRange */
fun <T> Array<out T>.copyOfRange(fromIndex: Int, toIndex: Int): Array<T>

/** Use `Array<out T>.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun <T> Array<out T>.count(): Int

/** Use `Array<out T>.count(predicate: (T) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun <T> Array<out T>.count(predicate: (T) -> Boolean): Int

/** Returns a list containing only distinct elements from the given array.
 * @see kotlin.collections.distinct */
fun <T> Array<out T>.distinct(): List<T>

/** Returns a list containing only elements from the given array having distinct keys returned by the given selector function.
 * @see kotlin.collections.distinctBy */
fun <T, K> Array<out T>.distinctBy(selector: (T) -> K): List<T>

/** Use `Array<out T>.drop(n: Int)` to obtain `List<T>`.
 * @see kotlin.collections.drop */
fun <T> Array<out T>.drop(n: Int): List<T>

/** Use `Array<out T>.dropLast(n: Int)` to obtain `List<T>`.
 * @see kotlin.collections.dropLast */
fun <T> Array<out T>.dropLast(n: Int): List<T>

/** Use `Array<out T>.dropLastWhile(predicate: (T) -> Boolean)` to obtain `List<T>`.
 * @see kotlin.collections.dropLastWhile */
fun <T> Array<out T>.dropLastWhile(predicate: (T) -> Boolean): List<T>

/** Use `Array<out T>.dropWhile(predicate: (T) -> Boolean)` to obtain `List<T>`.
 * @see kotlin.collections.dropWhile */
fun <T> Array<out T>.dropWhile(predicate: (T) -> Boolean): List<T>

/** Use `Array<out T>.elementAt(index: Int)` to obtain `T`.
 * @see kotlin.collections.elementAt */
fun <T> Array<out T>.elementAt(index: Int): T

/** Use `Array<out T>.elementAtOrElse(index: Int, defaultValue: (Int) -> T)` to obtain `T`.
 * @see kotlin.collections.elementAtOrElse */
fun <T> Array<out T>.elementAtOrElse(index: Int, defaultValue: (Int) -> T): T

/** Use `Array<out T>.elementAtOrNull(index: Int)` to obtain `T?`.
 * @see kotlin.collections.elementAtOrNull */
fun <T> Array<out T>.elementAtOrNull(index: Int): T?

/** Use `Array<T>.fill(element: T, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun <T> Array<T>.fill(element: T, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `Array<out T>.filter(predicate: (T) -> Boolean)` to obtain `List<T>`.
 * @see kotlin.collections.filter */
fun <T> Array<out T>.filter(predicate: (T) -> Boolean): List<T>

/** Use `Array<out T>.filterIndexed(predicate: (index: Int, T) -> Boolean)` to obtain `List<T>`.
 * @see kotlin.collections.filterIndexed */
fun <T> Array<out T>.filterIndexed(predicate: (index: Int, T) -> Boolean): List<T>

/** Use `Array<out T>.filterIndexedTo(destination: C, predicate: (index: Int, T) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <T, C : MutableCollection<in T>> Array<out T>.filterIndexedTo(destination: C, predicate: (index: Int, T) -> Boolean): C

/** Use `Array<*>.filterIsInstance()` to obtain `List<R>`.
 * @see kotlin.collections.filterIsInstance */
fun <reified R> Array<*>.filterIsInstance(): List<R>

/** Use `Array<*>.filterIsInstance(klass: Class<R>)` to obtain `List<R>`.
 * @see kotlin.collections.filterIsInstance */
fun <R> Array<*>.filterIsInstance(klass: Class<R>): List<R>

/** Use `Array<*>.filterIsInstanceTo(destination: C)` to obtain `C`.
 * @see kotlin.collections.filterIsInstanceTo */
fun <reified R, C : MutableCollection<in R>> Array<*>.filterIsInstanceTo(destination: C): C

/** Use `Array<*>.filterIsInstanceTo(destination: C, klass: Class<R>)` to obtain `C`.
 * @see kotlin.collections.filterIsInstanceTo */
fun <C : MutableCollection<in R>, R> Array<*>.filterIsInstanceTo(destination: C, klass: Class<R>): C

/** Use `Array<out T>.filterNot(predicate: (T) -> Boolean)` to obtain `List<T>`.
 * @see kotlin.collections.filterNot */
fun <T> Array<out T>.filterNot(predicate: (T) -> Boolean): List<T>

/** Use `Array<out T?>.filterNotNull()` to obtain `List<T>`.
 * @see kotlin.collections.filterNotNull */
fun <T : Any> Array<out T?>.filterNotNull(): List<T>

/** Use `Array<out T?>.filterNotNullTo(destination: C)` to obtain `C`.
 * @see kotlin.collections.filterNotNullTo */
fun <C : MutableCollection<in T>, T : Any> Array<out T?>.filterNotNullTo(destination: C): C

/** Use `Array<out T>.filterNotTo(destination: C, predicate: (T) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <T, C : MutableCollection<in T>> Array<out T>.filterNotTo(destination: C, predicate: (T) -> Boolean): C

/** Use `Array<out T>.filterTo(destination: C, predicate: (T) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <T, C : MutableCollection<in T>> Array<out T>.filterTo(destination: C, predicate: (T) -> Boolean): C

/** Use `Array<out T>.find(predicate: (T) -> Boolean)` to obtain `T?`.
 * @see kotlin.collections.find */
fun <T> Array<out T>.find(predicate: (T) -> Boolean): T?

/** Use `Array<out T>.findLast(predicate: (T) -> Boolean)` to obtain `T?`.
 * @see kotlin.collections.findLast */
fun <T> Array<out T>.findLast(predicate: (T) -> Boolean): T?

/** Use `Array<out T>.first()` to obtain `T`.
 * @see kotlin.collections.first */
fun <T> Array<out T>.first(): T

/** Use `Array<out T>.first(predicate: (T) -> Boolean)` to obtain `T`.
 * @see kotlin.collections.first */
fun <T> Array<out T>.first(predicate: (T) -> Boolean): T

/** Returns the first non-null value produced by transform function being applied to elements of this array in iteration order, or throws NoSuchElementException if no non-null value was produced.
 * @see kotlin.collections.firstNotNullOf */
fun <T, R : Any> Array<out T>.firstNotNullOf(transform: (T) -> R?): R

/** Returns the first non-null value produced by transform function being applied to elements of this array in iteration order, or null if no non-null value was produced.
 * @see kotlin.collections.firstNotNullOfOrNull */
fun <T, R : Any> Array<out T>.firstNotNullOfOrNull(transform: (T) -> R?): R?

/** Use `Array<out T>.firstOrNull()` to obtain `T?`.
 * @see kotlin.collections.firstOrNull */
fun <T> Array<out T>.firstOrNull(): T?

/** Use `Array<out T>.firstOrNull(predicate: (T) -> Boolean)` to obtain `T?`.
 * @see kotlin.collections.firstOrNull */
fun <T> Array<out T>.firstOrNull(predicate: (T) -> Boolean): T?

/** Use `Array<out T>.flatMap(transform: (T) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <T, R> Array<out T>.flatMap(transform: (T) -> Iterable<R>): List<R>

/** Returns a single list of all elements yielded from results of transform function being invoked on each element of original array.
 * @see kotlin.collections.flatMap */
fun <T, R> Array<out T>.flatMap(transform: (T) -> Sequence<R>): List<R>

/** Use `Array<out T>.flatMapIndexed(transform: (index: Int, T) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <T, R> Array<out T>.flatMapIndexed(transform: (index: Int, T) -> Iterable<R>): List<R>

/** Use `Array<out T>.flatMapIndexed(transform: (index: Int, T) -> Sequence<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <T, R> Array<out T>.flatMapIndexed(transform: (index: Int, T) -> Sequence<R>): List<R>

/** Use `Array<out T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Array<out T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Iterable<R>): C

/** Use `Array<out T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Sequence<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Array<out T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Sequence<R>): C

/** Use `Array<out T>.flatMapTo(destination: C, transform: (T) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <T, R, C : MutableCollection<in R>> Array<out T>.flatMapTo(destination: C, transform: (T) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element of original array, to the given destination.
 * @see kotlin.collections.flatMapTo */
fun <T, R, C : MutableCollection<in R>> Array<out T>.flatMapTo(destination: C, transform: (T) -> Sequence<R>): C

/** Returns a single list of all elements from all arrays in the given array.
 * @see kotlin.collections.flatten */
fun <T> Array<out Array<out T>>.flatten(): List<T>

/** Use `Array<out T>.fold(initial: R, operation: (acc: R, T) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <T, R> Array<out T>.fold(initial: R, operation: (acc: R, T) -> R): R

/** Use `Array<out T>.foldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <T, R> Array<out T>.foldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): R

/** Use `Array<out T>.foldRight(initial: R, operation: (T, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <T, R> Array<out T>.foldRight(initial: R, operation: (T, acc: R) -> R): R

/** Use `Array<out T>.foldRightIndexed(initial: R, operation: (index: Int, T, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <T, R> Array<out T>.foldRightIndexed(initial: R, operation: (index: Int, T, acc: R) -> R): R

/** Use `Array<out T>.forEach(action: (T) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun <T> Array<out T>.forEach(action: (T) -> Unit): Unit

/** Use `Array<out T>.forEachIndexed(action: (index: Int, T) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun <T> Array<out T>.forEachIndexed(action: (index: Int, T) -> Unit): Unit

/** Use `Array<out T>.getOrElse(index: Int, defaultValue: (Int) -> T)` to obtain `T`.
 * @see kotlin.collections.getOrElse */
fun <T> Array<out T>.getOrElse(index: Int, defaultValue: (Int) -> T): T

/** Use `Array<out T>.getOrNull(index: Int)` to obtain `T?`.
 * @see kotlin.collections.getOrNull */
fun <T> Array<out T>.getOrNull(index: Int): T?

/** Use `Array<out T>.groupBy(keySelector: (T) -> K)` to obtain `Map<K, List<T>>`.
 * @see kotlin.collections.groupBy */
fun <T, K> Array<out T>.groupBy(keySelector: (T) -> K): Map<K, List<T>>

/** Use `Array<out T>.groupBy(keySelector: (T) -> K, valueTransform: (T) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <T, K, V> Array<out T>.groupBy(keySelector: (T) -> K, valueTransform: (T) -> V): Map<K, List<V>>

/** Use `Array<out T>.groupByTo(destination: M, keySelector: (T) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <T, K, M : MutableMap<in K, MutableList<T>>> Array<out T>.groupByTo(destination: M, keySelector: (T) -> K): M

/** Use `Array<out T>.groupByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <T, K, V, M : MutableMap<in K, MutableList<V>>> Array<out T>.groupByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V): M

/** Creates a Grouping source from an array to be used later with one of group-and-fold operations using the specified keySelector function to extract a key from each element.
 * @see kotlin.collections.groupingBy */
fun <T, K> Array<out T>.groupingBy(crossinline keySelector: (T) -> K): Grouping<T, K>

/** Use `Array<out T>.indexOf(element: T)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun <T> Array<out T>.indexOf(element: T): Int

/** Use `Array<out T>.indexOfFirst(predicate: (T) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun <T> Array<out T>.indexOfFirst(predicate: (T) -> Boolean): Int

/** Use `Array<out T>.indexOfLast(predicate: (T) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun <T> Array<out T>.indexOfLast(predicate: (T) -> Boolean): Int

/** Use `Array<out T>.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val <T> Array<out T>.indices: IntRange

/** Use `Array<out T>.intersect(other: Iterable<T>)` to obtain `Set<T>`.
 * @see kotlin.collections.intersect */
fun <T> Array<out T>.intersect(other: Iterable<T>): Set<T>

/** Use `Array<out T>.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun <T> Array<out T>.isEmpty(): Boolean

/** Use `Array<out T>.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun <T> Array<out T>.isNotEmpty(): Boolean

/** Returns true if this nullable array is either null or empty.
 * @see kotlin.collections.isNullOrEmpty */
fun Array<*>?.isNullOrEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun <T : Comparable<T>> Array<out T>.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <T, R : Comparable<R>> Array<out T>.isSortedBy(selector: (T) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <T, R : Comparable<R>> Array<out T>.isSortedByDescending(selector: (T) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun <T : Comparable<T>> Array<out T>.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun <T> Array<out T>.isSortedWith(comparator: Comparator<in T>): Boolean

/** Use `Array<out T>.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <T, A : Appendable> Array<out T>.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null): A

/** Use `Array<out T>.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun <T> Array<out T>.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null): String

/** Use `Array<out T>.last()` to obtain `T`.
 * @see kotlin.collections.last */
fun <T> Array<out T>.last(): T

/** Use `Array<out T>.last(predicate: (T) -> Boolean)` to obtain `T`.
 * @see kotlin.collections.last */
fun <T> Array<out T>.last(predicate: (T) -> Boolean): T

/** Use `Array<out T>.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val <T> Array<out T>.lastIndex: Int

/** Use `Array<out T>.lastIndexOf(element: T)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun <T> Array<out T>.lastIndexOf(element: T): Int

/** Use `Array<out T>.lastOrNull()` to obtain `T?`.
 * @see kotlin.collections.lastOrNull */
fun <T> Array<out T>.lastOrNull(): T?

/** Use `Array<out T>.lastOrNull(predicate: (T) -> Boolean)` to obtain `T?`.
 * @see kotlin.collections.lastOrNull */
fun <T> Array<out T>.lastOrNull(predicate: (T) -> Boolean): T?

/** Use `Array<out T>.map(transform: (T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <T, R> Array<out T>.map(transform: (T) -> R): List<R>

/** Use `Array<out T>.mapIndexed(transform: (index: Int, T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <T, R> Array<out T>.mapIndexed(transform: (index: Int, T) -> R): List<R>

/** Returns a list containing only the non-null results of applying the given transform function to each element and its index in the original array.
 * @see kotlin.collections.mapIndexedNotNull */
fun <T, R : Any> Array<out T>.mapIndexedNotNull(transform: (index: Int, T) -> R?): List<R>

/** Applies the given transform function to each element and its index in the original array and appends only the non-null results to the given destination.
 * @see kotlin.collections.mapIndexedNotNullTo */
fun <T, R : Any, C : MutableCollection<in R>> Array<out T>.mapIndexedNotNullTo(destination: C, transform: (index: Int, T) -> R?): C

/** Use `Array<out T>.mapIndexedTo(destination: C, transform: (index: Int, T) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Array<out T>.mapIndexedTo(destination: C, transform: (index: Int, T) -> R): C

/** Returns a list containing only the non-null results of applying the given transform function to each element in the original array.
 * @see kotlin.collections.mapNotNull */
fun <T, R : Any> Array<out T>.mapNotNull(transform: (T) -> R?): List<R>

/** Applies the given transform function to each element in the original array and appends only the non-null results to the given destination.
 * @see kotlin.collections.mapNotNullTo */
fun <T, R : Any, C : MutableCollection<in R>> Array<out T>.mapNotNullTo(destination: C, transform: (T) -> R?): C

/** Use `Array<out T>.mapTo(destination: C, transform: (T) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <T, R, C : MutableCollection<in R>> Array<out T>.mapTo(destination: C, transform: (T) -> R): C

/** Use `Array<out Double>.max()` to obtain `Double`.
 * @see kotlin.collections.max */
fun Array<out Double>.max(): Double

/** Use `Array<out Float>.max()` to obtain `Float`.
 * @see kotlin.collections.max */
fun Array<out Float>.max(): Float

/** Returns the largest element.
 * @see kotlin.collections.max */
fun <T : Comparable<T>> Array<out T>.max(): T

/** Use `Array<out T>.max()` to obtain `T?`.
 * @see kotlin.collections.max */
fun <T : Comparable<T>> Array<out T>.max(): T?

/** Use `Array<out T>.maxBy(selector: (T) -> R)` to obtain `T`.
 * @see kotlin.collections.maxBy */
fun <T, R : Comparable<R>> Array<out T>.maxBy(selector: (T) -> R): T

/** Use `Array<out T>.maxBy(selector: (T) -> R)` to obtain `T?`.
 * @see kotlin.collections.maxBy */
fun <T, R : Comparable<R>> Array<out T>.maxBy(selector: (T) -> R): T?

/** Use `Array<out T>.maxByOrNull(selector: (T) -> R)` to obtain `T?`.
 * @see kotlin.collections.maxByOrNull */
fun <T, R : Comparable<R>> Array<out T>.maxByOrNull(selector: (T) -> R): T?

/** Use `Array<out T>.maxOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun <T> Array<out T>.maxOf(selector: (T) -> Double): Double

/** Use `Array<out T>.maxOf(selector: (T) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun <T> Array<out T>.maxOf(selector: (T) -> Float): Float

/** Returns the largest value among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.maxOf */
fun <T, R : Comparable<R>> Array<out T>.maxOf(selector: (T) -> R): R

/** Use `Array<out T>.maxOfOrNull(selector: (T) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun <T> Array<out T>.maxOfOrNull(selector: (T) -> Double): Double?

/** Use `Array<out T>.maxOfOrNull(selector: (T) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun <T> Array<out T>.maxOfOrNull(selector: (T) -> Float): Float?

/** Returns the largest value among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.maxOfOrNull */
fun <T, R : Comparable<R>> Array<out T>.maxOfOrNull(selector: (T) -> R): R?

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.maxOfWith */
fun <T, R> Array<out T>.maxOfWith(comparator: Comparator<in R>, selector: (T) -> R): R

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.maxOfWithOrNull */
fun <T, R> Array<out T>.maxOfWithOrNull(comparator: Comparator<in R>, selector: (T) -> R): R?

/** Use `Array<out Double>.maxOrNull()` to obtain `Double?`.
 * @see kotlin.collections.maxOrNull */
fun Array<out Double>.maxOrNull(): Double?

/** Use `Array<out Float>.maxOrNull()` to obtain `Float?`.
 * @see kotlin.collections.maxOrNull */
fun Array<out Float>.maxOrNull(): Float?

/** Returns the largest element or null if the array is empty.
 * @see kotlin.collections.maxOrNull */
fun <T : Comparable<T>> Array<out T>.maxOrNull(): T?

/** Use `Array<out T>.maxWith(comparator: Comparator<in T>)` to obtain `T`.
 * @see kotlin.collections.maxWith */
fun <T> Array<out T>.maxWith(comparator: Comparator<in T>): T

/** Use `Array<out T>.maxWith(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.maxWith */
fun <T> Array<out T>.maxWith(comparator: Comparator<in T>): T?

/** Use `Array<out T>.maxWithOrNull(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.maxWithOrNull */
fun <T> Array<out T>.maxWithOrNull(comparator: Comparator<in T>): T?

/** Use `Array<out Double>.min()` to obtain `Double`.
 * @see kotlin.collections.min */
fun Array<out Double>.min(): Double

/** Use `Array<out Float>.min()` to obtain `Float`.
 * @see kotlin.collections.min */
fun Array<out Float>.min(): Float

/** Returns the smallest element.
 * @see kotlin.collections.min */
fun <T : Comparable<T>> Array<out T>.min(): T

/** Use `Array<out T>.min()` to obtain `T?`.
 * @see kotlin.collections.min */
fun <T : Comparable<T>> Array<out T>.min(): T?

/** Use `Array<out T>.minBy(selector: (T) -> R)` to obtain `T`.
 * @see kotlin.collections.minBy */
fun <T, R : Comparable<R>> Array<out T>.minBy(selector: (T) -> R): T

/** Use `Array<out T>.minBy(selector: (T) -> R)` to obtain `T?`.
 * @see kotlin.collections.minBy */
fun <T, R : Comparable<R>> Array<out T>.minBy(selector: (T) -> R): T?

/** Use `Array<out T>.minByOrNull(selector: (T) -> R)` to obtain `T?`.
 * @see kotlin.collections.minByOrNull */
fun <T, R : Comparable<R>> Array<out T>.minByOrNull(selector: (T) -> R): T?

/** Use `Array<out T>.minOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun <T> Array<out T>.minOf(selector: (T) -> Double): Double

/** Use `Array<out T>.minOf(selector: (T) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun <T> Array<out T>.minOf(selector: (T) -> Float): Float

/** Returns the smallest value among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.minOf */
fun <T, R : Comparable<R>> Array<out T>.minOf(selector: (T) -> R): R

/** Use `Array<out T>.minOfOrNull(selector: (T) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun <T> Array<out T>.minOfOrNull(selector: (T) -> Double): Double?

/** Use `Array<out T>.minOfOrNull(selector: (T) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun <T> Array<out T>.minOfOrNull(selector: (T) -> Float): Float?

/** Returns the smallest value among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.minOfOrNull */
fun <T, R : Comparable<R>> Array<out T>.minOfOrNull(selector: (T) -> R): R?

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.minOfWith */
fun <T, R> Array<out T>.minOfWith(comparator: Comparator<in R>, selector: (T) -> R): R

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.minOfWithOrNull */
fun <T, R> Array<out T>.minOfWithOrNull(comparator: Comparator<in R>, selector: (T) -> R): R?

/** Use `Array<out Double>.minOrNull()` to obtain `Double?`.
 * @see kotlin.collections.minOrNull */
fun Array<out Double>.minOrNull(): Double?

/** Use `Array<out Float>.minOrNull()` to obtain `Float?`.
 * @see kotlin.collections.minOrNull */
fun Array<out Float>.minOrNull(): Float?

/** Returns the smallest element or null if the array is empty.
 * @see kotlin.collections.minOrNull */
fun <T : Comparable<T>> Array<out T>.minOrNull(): T?

/** Use `Array<out T>.minWith(comparator: Comparator<in T>)` to obtain `T`.
 * @see kotlin.collections.minWith */
fun <T> Array<out T>.minWith(comparator: Comparator<in T>): T

/** Use `Array<out T>.minWith(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.minWith */
fun <T> Array<out T>.minWith(comparator: Comparator<in T>): T?

/** Use `Array<out T>.minWithOrNull(comparator: Comparator<in T>)` to obtain `T?`.
 * @see kotlin.collections.minWithOrNull */
fun <T> Array<out T>.minWithOrNull(comparator: Comparator<in T>): T?

/** Use `Array<out T>.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun <T> Array<out T>.none(): Boolean

/** Use `Array<out T>.none(predicate: (T) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun <T> Array<out T>.none(predicate: (T) -> Boolean): Boolean

/** Use `Array<out T>.onEach(action: (T) -> Unit)` to obtain `Array<out T>`.
 * @see kotlin.collections.onEach */
fun <T> Array<out T>.onEach(action: (T) -> Unit): Array<out T>

/** Use `Array<out T>.onEachIndexed(action: (index: Int, T) -> Unit)` to obtain `Array<out T>`.
 * @see kotlin.collections.onEachIndexed */
fun <T> Array<out T>.onEachIndexed(action: (index: Int, T) -> Unit): Array<out T>

/** Returns the array if it's not null, or an empty array otherwise.
 * @see kotlin.collections.orEmpty */
fun <reified T> Array<out T>?.orEmpty(): Array<out T>

/** Returns the array if it's not null, or an empty array otherwise.
 * @see kotlin.collections.orEmpty */
fun <T> Array<out T>?.orEmpty(): Array<out T>

/** Use `Array<out T>.partition(predicate: (T) -> Boolean)` to obtain `Pair<List<T>, List<T>>`.
 * @see kotlin.collections.partition */
fun <T> Array<out T>.partition(predicate: (T) -> Boolean): Pair<List<T>, List<T>>

/** Use `Array<T>.plus(element: T)` to obtain `Array<T>`.
 * @see kotlin.collections.plus */
fun <T> Array<T>.plus(element: T): Array<T>

/** Use `Array<T>.plus(elements: Collection<T>)` to obtain `Array<T>`.
 * @see kotlin.collections.plus */
fun <T> Array<T>.plus(elements: Collection<T>): Array<T>

/** Use `Array<T>.plus(elements: Array<out T>)` to obtain `Array<T>`.
 * @see kotlin.collections.plus */
fun <T> Array<T>.plus(elements: Array<out T>): Array<T>

/** Use `Array<out T>.plus(element: T)` to obtain `Array<T>`.
 * @see kotlin.collections.plus */
fun <T> Array<out T>.plus(element: T): Array<T>

/** Use `Array<out T>.plus(elements: Collection<T>)` to obtain `Array<T>`.
 * @see kotlin.collections.plus */
fun <T> Array<out T>.plus(elements: Collection<T>): Array<T>

/** Use `Array<out T>.plus(elements: Array<out T>)` to obtain `Array<T>`.
 * @see kotlin.collections.plus */
fun <T> Array<out T>.plus(elements: Array<out T>): Array<T>

/** Returns an array containing all elements of the original array and then the given element.
 * @see kotlin.collections.plusElement */
fun <T> Array<T>.plusElement(element: T): Array<T>

/** Returns an array containing all elements of the original array and then the given element.
 * @see kotlin.collections.plusElement */
fun <T> Array<out T>.plusElement(element: T): Array<T>

/** Use `Array<out T>.random()` to obtain `T`.
 * @see kotlin.collections.random */
fun <T> Array<out T>.random(): T

/** Use `Array<out T>.random(random: Random)` to obtain `T`.
 * @see kotlin.collections.random */
fun <T> Array<out T>.random(random: Random): T

/** Use `Array<out T>.randomOrNull()` to obtain `T?`.
 * @see kotlin.collections.randomOrNull */
fun <T> Array<out T>.randomOrNull(): T?

/** Use `Array<out T>.randomOrNull(random: Random)` to obtain `T?`.
 * @see kotlin.collections.randomOrNull */
fun <T> Array<out T>.randomOrNull(random: Random): T?

/** Use `Array<out T>.reduce(operation: (acc: S, T) -> S)` to obtain `S`.
 * @see kotlin.collections.reduce */
fun <S, T : S> Array<out T>.reduce(operation: (acc: S, T) -> S): S

/** Use `Array<out T>.reduceIndexed(operation: (index: Int, acc: S, T) -> S)` to obtain `S`.
 * @see kotlin.collections.reduceIndexed */
fun <S, T : S> Array<out T>.reduceIndexed(operation: (index: Int, acc: S, T) -> S): S

/** Use `Array<out T>.reduceIndexedOrNull(operation: (index: Int, acc: S, T) -> S)` to obtain `S?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun <S, T : S> Array<out T>.reduceIndexedOrNull(operation: (index: Int, acc: S, T) -> S): S?

/** Use `Array<out T>.reduceOrNull(operation: (acc: S, T) -> S)` to obtain `S?`.
 * @see kotlin.collections.reduceOrNull */
fun <S, T : S> Array<out T>.reduceOrNull(operation: (acc: S, T) -> S): S?

/** Use `Array<out T>.reduceRight(operation: (T, acc: S) -> S)` to obtain `S`.
 * @see kotlin.collections.reduceRight */
fun <S, T : S> Array<out T>.reduceRight(operation: (T, acc: S) -> S): S

/** Use `Array<out T>.reduceRightIndexed(operation: (index: Int, T, acc: S) -> S)` to obtain `S`.
 * @see kotlin.collections.reduceRightIndexed */
fun <S, T : S> Array<out T>.reduceRightIndexed(operation: (index: Int, T, acc: S) -> S): S

/** Use `Array<out T>.reduceRightIndexedOrNull(operation: (index: Int, T, acc: S) -> S)` to obtain `S?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun <S, T : S> Array<out T>.reduceRightIndexedOrNull(operation: (index: Int, T, acc: S) -> S): S?

/** Use `Array<out T>.reduceRightOrNull(operation: (T, acc: S) -> S)` to obtain `S?`.
 * @see kotlin.collections.reduceRightOrNull */
fun <S, T : S> Array<out T>.reduceRightOrNull(operation: (T, acc: S) -> S): S?

/** Use `Array<T?>.requireNoNulls()` to obtain `Array<T>`.
 * @see kotlin.collections.requireNoNulls */
fun <T : Any> Array<T?>.requireNoNulls(): Array<T>

/** Use `Array<T>.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun <T> Array<T>.reverse(): Unit

/** Use `Array<T>.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun <T> Array<T>.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `Array<out T>.reversed()` to obtain `List<T>`.
 * @see kotlin.collections.reversed */
fun <T> Array<out T>.reversed(): List<T>

/** Use `Array<T>.reversedArray()` to obtain `Array<T>`.
 * @see kotlin.collections.reversedArray */
fun <T> Array<T>.reversedArray(): Array<T>

/** Use `Array<out T>.runningFold(initial: R, operation: (acc: R, T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <T, R> Array<out T>.runningFold(initial: R, operation: (acc: R, T) -> R): List<R>

/** Use `Array<out T>.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <T, R> Array<out T>.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with the first element of this array.
 * @see kotlin.collections.runningReduce */
fun <S, T : S> Array<out T>.runningReduce(operation: (acc: S, T) -> S): List<S>

/** Use `Array<out T>.runningReduceIndexed(operation: (index: Int, acc: S, T) -> S)` to obtain `List<S>`.
 * @see kotlin.collections.runningReduceIndexed */
fun <S, T : S> Array<out T>.runningReduceIndexed(operation: (index: Int, acc: S, T) -> S): List<S>

/** Use `Array<out T>.scan(initial: R, operation: (acc: R, T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <T, R> Array<out T>.scan(initial: R, operation: (acc: R, T) -> R): List<R>

/** Use `Array<out T>.scanIndexed(initial: R, operation: (index: Int, acc: R, T) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <T, R> Array<out T>.scanIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): List<R>

/** Use `Array<T>.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun <T> Array<T>.shuffle(): Unit

/** Use `Array<T>.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun <T> Array<T>.shuffle(random: Random): Unit

/** Use `Array<out T>.single()` to obtain `T`.
 * @see kotlin.collections.single */
fun <T> Array<out T>.single(): T

/** Use `Array<out T>.single(predicate: (T) -> Boolean)` to obtain `T`.
 * @see kotlin.collections.single */
fun <T> Array<out T>.single(predicate: (T) -> Boolean): T

/** Use `Array<out T>.singleOrNull()` to obtain `T?`.
 * @see kotlin.collections.singleOrNull */
fun <T> Array<out T>.singleOrNull(): T?

/** Use `Array<out T>.singleOrNull(predicate: (T) -> Boolean)` to obtain `T?`.
 * @see kotlin.collections.singleOrNull */
fun <T> Array<out T>.singleOrNull(predicate: (T) -> Boolean): T?

/** Use `Array<out T>.slice(indices: IntRange)` to obtain `List<T>`.
 * @see kotlin.collections.slice */
fun <T> Array<out T>.slice(indices: IntRange): List<T>

/** Use `Array<out T>.slice(indices: Iterable<Int>)` to obtain `List<T>`.
 * @see kotlin.collections.slice */
fun <T> Array<out T>.slice(indices: Iterable<Int>): List<T>

/** Use `Array<T>.sliceArray(indices: Collection<Int>)` to obtain `Array<T>`.
 * @see kotlin.collections.sliceArray */
fun <T> Array<T>.sliceArray(indices: Collection<Int>): Array<T>

/** Use `Array<T>.sliceArray(indices: IntRange)` to obtain `Array<T>`.
 * @see kotlin.collections.sliceArray */
fun <T> Array<T>.sliceArray(indices: IntRange): Array<T>

/** Sorts the array in-place according to the natural order of its elements.
 * @see kotlin.collections.sort */
fun <T : Comparable<T>> Array<out T>.sort(): Unit

/** Sorts a range in the array in-place.
 * @see kotlin.collections.sort */
fun <T : Comparable<T>> Array<out T>.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Warning since 1.6
 * @see kotlin.collections.sort */
fun <T> Array<out T>.sort(comparison: (a: T, b: T) -> Int): Unit

/** Sorts the array in-place according to the natural order of its elements.
 * @see kotlin.collections.sort */
fun <T> Array<out T>.sort(): Unit

/** Sorts a range in the array in-place.
 * @see kotlin.collections.sort */
fun <T> Array<out T>.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Sorts elements in the array in-place according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortBy */
fun <T, R : Comparable<R>> Array<out T>.sortBy(crossinline selector: (T) -> R?): Unit

/** Sorts elements in the array in-place descending according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortByDescending */
fun <T, R : Comparable<R>> Array<out T>.sortByDescending(crossinline selector: (T) -> R?): Unit

/** Sorts elements in the array in-place descending according to their natural sort order.
 * @see kotlin.collections.sortDescending */
fun <T : Comparable<T>> Array<out T>.sortDescending(): Unit

/** Sorts elements of the array in the specified range in-place. The elements are sorted descending according to their natural sort order.
 * @see kotlin.collections.sortDescending */
fun <T : Comparable<T>> Array<out T>.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Returns a list of all elements sorted according to their natural sort order.
 * @see kotlin.collections.sorted */
fun <T : Comparable<T>> Array<out T>.sorted(): List<T>

/** Returns an array with all elements of this array sorted according to their natural sort order.
 * @see kotlin.collections.sortedArray */
fun <T : Comparable<T>> Array<T>.sortedArray(): Array<T>

/** Returns an array with all elements of this array sorted descending according to their natural sort order.
 * @see kotlin.collections.sortedArrayDescending */
fun <T : Comparable<T>> Array<T>.sortedArrayDescending(): Array<T>

/** Returns an array with all elements of this array sorted according to the specified comparator.
 * @see kotlin.collections.sortedArrayWith */
fun <T> Array<out T>.sortedArrayWith(comparator: Comparator<in T>): Array<out T>

/** Use `Array<out T>.sortedBy(crossinline selector: (T) -> R?)` to obtain `List<T>`.
 * @see kotlin.collections.sortedBy */
fun <T, R : Comparable<R>> Array<out T>.sortedBy(crossinline selector: (T) -> R?): List<T>

/** Use `Array<out T>.sortedByDescending(crossinline selector: (T) -> R?)` to obtain `List<T>`.
 * @see kotlin.collections.sortedByDescending */
fun <T, R : Comparable<R>> Array<out T>.sortedByDescending(crossinline selector: (T) -> R?): List<T>

/** Returns a list of all elements sorted descending according to their natural sort order.
 * @see kotlin.collections.sortedDescending */
fun <T : Comparable<T>> Array<out T>.sortedDescending(): List<T>

/** Returns a list of all elements sorted according to the specified comparator.
 * @see kotlin.collections.sortedWith */
fun <T> Array<out T>.sortedWith(comparator: Comparator<in T>): List<T>

/** Sorts the array in-place according to the order specified by the given comparator.
 * @see kotlin.collections.sortWith */
fun <T> Array<out T>.sortWith(comparator: Comparator<in T>): Unit

/** Sorts a range in the array in-place with the given comparator.
 * @see kotlin.collections.sortWith */
fun <T> Array<out T>.sortWith(comparator: Comparator<in T>, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `Array<out T>.subtract(other: Iterable<T>)` to obtain `Set<T>`.
 * @see kotlin.collections.subtract */
fun <T> Array<out T>.subtract(other: Iterable<T>): Set<T>

/** Use `Array<out Byte>.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun Array<out Byte>.sum(): Int

/** Use `Array<out Short>.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun Array<out Short>.sum(): Int

/** Use `Array<out Int>.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun Array<out Int>.sum(): Int

/** Use `Array<out Long>.sum()` to obtain `Long`.
 * @see kotlin.collections.sum */
fun Array<out Long>.sum(): Long

/** Use `Array<out Float>.sum()` to obtain `Float`.
 * @see kotlin.collections.sum */
fun Array<out Float>.sum(): Float

/** Use `Array<out Double>.sum()` to obtain `Double`.
 * @see kotlin.collections.sum */
fun Array<out Double>.sum(): Double

/** Use `Array<out UInt>.sum()` to obtain `UInt`.
 * @see kotlin.collections.sum */
fun Array<out UInt>.sum(): UInt

/** Use `Array<out ULong>.sum()` to obtain `ULong`.
 * @see kotlin.collections.sum */
fun Array<out ULong>.sum(): ULong

/** Use `Array<out UByte>.sum()` to obtain `UInt`.
 * @see kotlin.collections.sum */
fun Array<out UByte>.sum(): UInt

/** Returns the sum of all elements in the array.
 * @see kotlin.collections.sum */
fun Array<out UShort>.sum(): UInt

/** Use `Array<out T>.sumBy(selector: (T) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun <T> Array<out T>.sumBy(selector: (T) -> Int): Int

/** Use `Array<out T>.sumByDouble(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun <T> Array<out T>.sumByDouble(selector: (T) -> Double): Double

/** Use `Array<out T>.sumOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun <T> Array<out T>.sumOf(selector: (T) -> Double): Double

/** Use `Array<out T>.sumOf(selector: (T) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun <T> Array<out T>.sumOf(selector: (T) -> Int): Int

/** Use `Array<out T>.sumOf(selector: (T) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun <T> Array<out T>.sumOf(selector: (T) -> Long): Long

/** Use `Array<out T>.sumOf(selector: (T) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun <T> Array<out T>.sumOf(selector: (T) -> UInt): UInt

/** Use `Array<out T>.sumOf(selector: (T) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun <T> Array<out T>.sumOf(selector: (T) -> ULong): ULong

/** Use `Array<out T>.sumOf(selector: (T) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun <T> Array<out T>.sumOf(selector: (T) -> BigDecimal): BigDecimal

/** Use `Array<out T>.sumOf(selector: (T) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun <T> Array<out T>.sumOf(selector: (T) -> BigInteger): BigInteger

/** Use `Array<out T>.take(n: Int)` to obtain `List<T>`.
 * @see kotlin.collections.take */
fun <T> Array<out T>.take(n: Int): List<T>

/** Use `Array<out T>.takeLast(n: Int)` to obtain `List<T>`.
 * @see kotlin.collections.takeLast */
fun <T> Array<out T>.takeLast(n: Int): List<T>

/** Use `Array<out T>.takeLastWhile(predicate: (T) -> Boolean)` to obtain `List<T>`.
 * @see kotlin.collections.takeLastWhile */
fun <T> Array<out T>.takeLastWhile(predicate: (T) -> Boolean): List<T>

/** Use `Array<out T>.takeWhile(predicate: (T) -> Boolean)` to obtain `List<T>`.
 * @see kotlin.collections.takeWhile */
fun <T> Array<out T>.takeWhile(predicate: (T) -> Boolean): List<T>

/** Returns an array of Boolean containing all of the elements of this generic array.
 * @see kotlin.collections.toBooleanArray */
fun Array<out Boolean>.toBooleanArray(): BooleanArray

/** Returns an array of Byte containing all of the elements of this generic array.
 * @see kotlin.collections.toByteArray */
fun Array<out Byte>.toByteArray(): ByteArray

/** Returns an array of Char containing all of the elements of this generic array.
 * @see kotlin.collections.toCharArray */
fun Array<out Char>.toCharArray(): CharArray

/** Use `Array<out T>.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <T, C : MutableCollection<in T>> Array<out T>.toCollection(destination: C): C

/** Returns an array of Double containing all of the elements of this generic array.
 * @see kotlin.collections.toDoubleArray */
fun Array<out Double>.toDoubleArray(): DoubleArray

/** Returns an array of Float containing all of the elements of this generic array.
 * @see kotlin.collections.toFloatArray */
fun Array<out Float>.toFloatArray(): FloatArray

/** Use `Array<out T>.toHashSet()` to obtain `HashSet<T>`.
 * @see kotlin.collections.toHashSet */
fun <T> Array<out T>.toHashSet(): HashSet<T>

/** Returns an array of Int containing all of the elements of this generic array.
 * @see kotlin.collections.toIntArray */
fun Array<out Int>.toIntArray(): IntArray

/** Use `Array<out T>.toList()` to obtain `List<T>`.
 * @see kotlin.collections.toList */
fun <T> Array<out T>.toList(): List<T>

/** Returns an array of Long containing all of the elements of this generic array.
 * @see kotlin.collections.toLongArray */
fun Array<out Long>.toLongArray(): LongArray

/** Returns a new map containing all key-value pairs from the given array of pairs.
 * @see kotlin.collections.toMap */
fun <K, V> Array<out Pair<K, V>>.toMap(): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs from the given array of pairs.
 * @see kotlin.collections.toMap */
fun <K, V, M : MutableMap<in K, in V>> Array<out Pair<K, V>>.toMap(destination: M): M

/** Use `Array<out T>.toMutableList()` to obtain `MutableList<T>`.
 * @see kotlin.collections.toMutableList */
fun <T> Array<out T>.toMutableList(): MutableList<T>

/** Use `Array<out T>.toMutableSet()` to obtain `MutableSet<T>`.
 * @see kotlin.collections.toMutableSet */
fun <T> Array<out T>.toMutableSet(): MutableSet<T>

/** Use `Array<out T>.toSet()` to obtain `Set<T>`.
 * @see kotlin.collections.toSet */
fun <T> Array<out T>.toSet(): Set<T>

/** Returns an array of Short containing all of the elements of this generic array.
 * @see kotlin.collections.toShortArray */
fun Array<out Short>.toShortArray(): ShortArray

/** Use `Array<out T>.toSortedSet()` to obtain `SortedSet<T>`.
 * @see kotlin.collections.toSortedSet */
fun <T : Comparable<T>> Array<out T>.toSortedSet(): SortedSet<T>

/** Use `Array<out T>.toSortedSet(comparator: Comparator<in T>)` to obtain `SortedSet<T>`.
 * @see kotlin.collections.toSortedSet */
fun <T> Array<out T>.toSortedSet(comparator: Comparator<in T>): SortedSet<T>

/** Returns an array of UByte containing all of the elements of this generic array.
 * @see kotlin.collections.toUByteArray */
fun Array<out UByte>.toUByteArray(): UByteArray

/** Returns an array of UInt containing all of the elements of this generic array.
 * @see kotlin.collections.toUIntArray */
fun Array<out UInt>.toUIntArray(): UIntArray

/** Returns an array of ULong containing all of the elements of this generic array.
 * @see kotlin.collections.toULongArray */
fun Array<out ULong>.toULongArray(): ULongArray

/** Returns an array of UShort containing all of the elements of this generic array.
 * @see kotlin.collections.toUShortArray */
fun Array<out UShort>.toUShortArray(): UShortArray

/** Use `Array<out T>.union(other: Iterable<T>)` to obtain `Set<T>`.
 * @see kotlin.collections.union */
fun <T> Array<out T>.union(other: Iterable<T>): Set<T>

/** Returns a pair of lists, where first list is built from the first values of each pair from this array, second list is built from the second values of each pair from this array.
 * @see kotlin.collections.unzip */
fun <T, R> Array<out Pair<T, R>>.unzip(): Pair<List<T>, List<R>>

/** Use `Array<out T>.withIndex()` to obtain `Iterable<IndexedValue<T>>`.
 * @see kotlin.collections.withIndex */
fun <T> Array<out T>.withIndex(): Iterable<IndexedValue<T>>

/** Use `Array<out T>.zip(other: Array<out R>)` to obtain `List<Pair<T, R>>`.
 * @see kotlin.collections.zip */
fun <T, R> Array<out T>.zip(other: Array<out R>): List<Pair<T, R>>

/** Use `Array<out T>.zip(other: Array<out R>, transform: (a: T, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <T, R, V> Array<out T>.zip(other: Array<out R>, transform: (a: T, b: R) -> V): List<V>

/** Use `Array<out T>.zip(other: Iterable<R>)` to obtain `List<Pair<T, R>>`.
 * @see kotlin.collections.zip */
fun <T, R> Array<out T>.zip(other: Iterable<R>): List<Pair<T, R>>

/** Use `Array<out T>.zip(other: Iterable<R>, transform: (a: T, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <T, R, V> Array<out T>.zip(other: Iterable<R>, transform: (a: T, b: R) -> V): List<V>
