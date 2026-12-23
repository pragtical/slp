package kotlin.collections

/** Use `LongArray.all(predicate: (Long) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun LongArray.all(predicate: (Long) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun LongArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> LongArray.allDistinctBy(selector: (Long) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun LongArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> LongArray.allEqualBy(selector: (Long) -> K): Boolean

/** Use `LongArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun LongArray.any(): Boolean

/** Use `LongArray.any(predicate: (Long) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun LongArray.any(predicate: (Long) -> Boolean): Boolean

/** Use `LongArray.asIterable()` to obtain `Iterable<Long>`.
 * @see kotlin.collections.asIterable */
fun LongArray.asIterable(): Iterable<Long>

/** Use `LongArray.asList()` to obtain `List<Long>`.
 * @see kotlin.collections.asList */
fun LongArray.asList(): List<Long>

/** Use `LongArray.asSequence()` to obtain `Sequence<Long>`.
 * @see kotlin.collections.asSequence */
fun LongArray.asSequence(): Sequence<Long>

/** Use `LongArray.associate(transform: (Long) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <K, V> LongArray.associate(transform: (Long) -> Pair<K, V>): Map<K, V>

/** Use `LongArray.associateBy(keySelector: (Long) -> K)` to obtain `Map<K, Long>`.
 * @see kotlin.collections.associateBy */
fun <K> LongArray.associateBy(keySelector: (Long) -> K): Map<K, Long>

/** Use `LongArray.associateBy(keySelector: (Long) -> K, valueTransform: (Long) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <K, V> LongArray.associateBy(keySelector: (Long) -> K, valueTransform: (Long) -> V): Map<K, V>

/** Use `LongArray.associateByTo(destination: M, keySelector: (Long) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Long>> LongArray.associateByTo(destination: M, keySelector: (Long) -> K): M

/** Use `LongArray.associateByTo(destination: M, keySelector: (Long) -> K, valueTransform: (Long) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> LongArray.associateByTo(destination: M, keySelector: (Long) -> K, valueTransform: (Long) -> V): M

/** Use `LongArray.associateTo(destination: M, transform: (Long) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> LongArray.associateTo(destination: M, transform: (Long) -> Pair<K, V>): M

/** Use `LongArray.associateWith(valueSelector: (Long) -> V)` to obtain `Map<Long, V>`.
 * @see kotlin.collections.associateWith */
fun <V> LongArray.associateWith(valueSelector: (Long) -> V): Map<Long, V>

/** Use `LongArray.associateWithTo(destination: M, valueSelector: (Long) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Long, in V>> LongArray.associateWithTo(destination: M, valueSelector: (Long) -> V): M

/** Returns an array of type ULongArray, which is a view of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asULongArray */
fun LongArray.asULongArray(): ULongArray

/** Use `LongArray.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun LongArray.average(): Double

/** Use `LongArray.binarySearch(element: Long, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun LongArray.binarySearch(element: Long, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `LongArray.component1()` to obtain `Long`.
 * @see kotlin.collections.component1 */
fun LongArray.component1(): Long

/** Use `LongArray.component2()` to obtain `Long`.
 * @see kotlin.collections.component2 */
fun LongArray.component2(): Long

/** Use `LongArray.component3()` to obtain `Long`.
 * @see kotlin.collections.component3 */
fun LongArray.component3(): Long

/** Use `LongArray.component4()` to obtain `Long`.
 * @see kotlin.collections.component4 */
fun LongArray.component4(): Long

/** Use `LongArray.component5()` to obtain `Long`.
 * @see kotlin.collections.component5 */
fun LongArray.component5(): Long

/** Use `LongArray.contains(element: Long)` to obtain `Boolean`.
 * @see kotlin.collections.contains */
fun LongArray.contains(element: Long): Boolean

/** Checks if the two specified arrays are structurally equal to one another.
 * @see kotlin.collections.contentEquals */
fun LongArray?.contentEquals(other: LongArray?): Boolean

/** Use `LongArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun LongArray?.contentHashCode(): Int

/** Use `LongArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun LongArray?.contentToString(): String

/** Use `LongArray.copyInto(destination: LongArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `LongArray`.
 * @see kotlin.collections.copyInto */
fun LongArray.copyInto(destination: LongArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): LongArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun LongArray.copyOf(newSize: Int, init: (Int) -> Long): LongArray

/** Use `LongArray.copyOf()` to obtain `LongArray`.
 * @see kotlin.collections.copyOf */
fun LongArray.copyOf(): LongArray

/** Use `LongArray.copyOf(newSize: Int)` to obtain `LongArray`.
 * @see kotlin.collections.copyOf */
fun LongArray.copyOf(newSize: Int): LongArray

/** Use `LongArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `LongArray`.
 * @see kotlin.collections.copyOfRange */
fun LongArray.copyOfRange(fromIndex: Int, toIndex: Int): LongArray

/** Use `LongArray.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun LongArray.count(): Int

/** Use `LongArray.count(predicate: (Long) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun LongArray.count(predicate: (Long) -> Boolean): Int

/** Use `LongArray.distinct()` to obtain `List<Long>`.
 * @see kotlin.collections.distinct */
fun LongArray.distinct(): List<Long>

/** Use `LongArray.distinctBy(selector: (Long) -> K)` to obtain `List<Long>`.
 * @see kotlin.collections.distinctBy */
fun <K> LongArray.distinctBy(selector: (Long) -> K): List<Long>

/** Use `LongArray.drop(n: Int)` to obtain `List<Long>`.
 * @see kotlin.collections.drop */
fun LongArray.drop(n: Int): List<Long>

/** Use `LongArray.dropLast(n: Int)` to obtain `List<Long>`.
 * @see kotlin.collections.dropLast */
fun LongArray.dropLast(n: Int): List<Long>

/** Use `LongArray.dropLastWhile(predicate: (Long) -> Boolean)` to obtain `List<Long>`.
 * @see kotlin.collections.dropLastWhile */
fun LongArray.dropLastWhile(predicate: (Long) -> Boolean): List<Long>

/** Use `LongArray.dropWhile(predicate: (Long) -> Boolean)` to obtain `List<Long>`.
 * @see kotlin.collections.dropWhile */
fun LongArray.dropWhile(predicate: (Long) -> Boolean): List<Long>

/** Use `LongArray.elementAt(index: Int)` to obtain `Long`.
 * @see kotlin.collections.elementAt */
fun LongArray.elementAt(index: Int): Long

/** Use `LongArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Long)` to obtain `Long`.
 * @see kotlin.collections.elementAtOrElse */
fun LongArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Long): Long

/** Use `LongArray.elementAtOrNull(index: Int)` to obtain `Long?`.
 * @see kotlin.collections.elementAtOrNull */
fun LongArray.elementAtOrNull(index: Int): Long?

/** Use `LongArray.fill(element: Long, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun LongArray.fill(element: Long, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `LongArray.filter(predicate: (Long) -> Boolean)` to obtain `List<Long>`.
 * @see kotlin.collections.filter */
fun LongArray.filter(predicate: (Long) -> Boolean): List<Long>

/** Use `LongArray.filterIndexed(predicate: (index: Int, Long) -> Boolean)` to obtain `List<Long>`.
 * @see kotlin.collections.filterIndexed */
fun LongArray.filterIndexed(predicate: (index: Int, Long) -> Boolean): List<Long>

/** Use `LongArray.filterIndexedTo(destination: C, predicate: (index: Int, Long) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Long>> LongArray.filterIndexedTo(destination: C, predicate: (index: Int, Long) -> Boolean): C

/** Use `LongArray.filterNot(predicate: (Long) -> Boolean)` to obtain `List<Long>`.
 * @see kotlin.collections.filterNot */
fun LongArray.filterNot(predicate: (Long) -> Boolean): List<Long>

/** Use `LongArray.filterNotTo(destination: C, predicate: (Long) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Long>> LongArray.filterNotTo(destination: C, predicate: (Long) -> Boolean): C

/** Use `LongArray.filterTo(destination: C, predicate: (Long) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Long>> LongArray.filterTo(destination: C, predicate: (Long) -> Boolean): C

/** Use `LongArray.find(predicate: (Long) -> Boolean)` to obtain `Long?`.
 * @see kotlin.collections.find */
fun LongArray.find(predicate: (Long) -> Boolean): Long?

/** Use `LongArray.findLast(predicate: (Long) -> Boolean)` to obtain `Long?`.
 * @see kotlin.collections.findLast */
fun LongArray.findLast(predicate: (Long) -> Boolean): Long?

/** Use `LongArray.first()` to obtain `Long`.
 * @see kotlin.collections.first */
fun LongArray.first(): Long

/** Use `LongArray.first(predicate: (Long) -> Boolean)` to obtain `Long`.
 * @see kotlin.collections.first */
fun LongArray.first(predicate: (Long) -> Boolean): Long

/** Use `LongArray.firstOrNull()` to obtain `Long?`.
 * @see kotlin.collections.firstOrNull */
fun LongArray.firstOrNull(): Long?

/** Use `LongArray.firstOrNull(predicate: (Long) -> Boolean)` to obtain `Long?`.
 * @see kotlin.collections.firstOrNull */
fun LongArray.firstOrNull(predicate: (Long) -> Boolean): Long?

/** Use `LongArray.flatMap(transform: (Long) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> LongArray.flatMap(transform: (Long) -> Iterable<R>): List<R>

/** Use `LongArray.flatMapIndexed(transform: (index: Int, Long) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> LongArray.flatMapIndexed(transform: (index: Int, Long) -> Iterable<R>): List<R>

/** Use `LongArray.flatMapIndexedTo(destination: C, transform: (index: Int, Long) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> LongArray.flatMapIndexedTo(destination: C, transform: (index: Int, Long) -> Iterable<R>): C

/** Use `LongArray.flatMapTo(destination: C, transform: (Long) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> LongArray.flatMapTo(destination: C, transform: (Long) -> Iterable<R>): C

/** Use `LongArray.fold(initial: R, operation: (acc: R, Long) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> LongArray.fold(initial: R, operation: (acc: R, Long) -> R): R

/** Use `LongArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Long) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> LongArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Long) -> R): R

/** Use `LongArray.foldRight(initial: R, operation: (Long, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> LongArray.foldRight(initial: R, operation: (Long, acc: R) -> R): R

/** Use `LongArray.foldRightIndexed(initial: R, operation: (index: Int, Long, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> LongArray.foldRightIndexed(initial: R, operation: (index: Int, Long, acc: R) -> R): R

/** Use `LongArray.forEach(action: (Long) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun LongArray.forEach(action: (Long) -> Unit): Unit

/** Use `LongArray.forEachIndexed(action: (index: Int, Long) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun LongArray.forEachIndexed(action: (index: Int, Long) -> Unit): Unit

/** Use `LongArray.getOrElse(index: Int, defaultValue: (Int) -> Long)` to obtain `Long`.
 * @see kotlin.collections.getOrElse */
fun LongArray.getOrElse(index: Int, defaultValue: (Int) -> Long): Long

/** Use `LongArray.getOrNull(index: Int)` to obtain `Long?`.
 * @see kotlin.collections.getOrNull */
fun LongArray.getOrNull(index: Int): Long?

/** Use `LongArray.groupBy(keySelector: (Long) -> K)` to obtain `Map<K, List<Long>>`.
 * @see kotlin.collections.groupBy */
fun <K> LongArray.groupBy(keySelector: (Long) -> K): Map<K, List<Long>>

/** Use `LongArray.groupBy(keySelector: (Long) -> K, valueTransform: (Long) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> LongArray.groupBy(keySelector: (Long) -> K, valueTransform: (Long) -> V): Map<K, List<V>>

/** Use `LongArray.groupByTo(destination: M, keySelector: (Long) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Long>>> LongArray.groupByTo(destination: M, keySelector: (Long) -> K): M

/** Use `LongArray.groupByTo(destination: M, keySelector: (Long) -> K, valueTransform: (Long) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> LongArray.groupByTo(destination: M, keySelector: (Long) -> K, valueTransform: (Long) -> V): M

/** Use `LongArray.indexOf(element: Long)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun LongArray.indexOf(element: Long): Int

/** Use `LongArray.indexOfFirst(predicate: (Long) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun LongArray.indexOfFirst(predicate: (Long) -> Boolean): Int

/** Use `LongArray.indexOfLast(predicate: (Long) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun LongArray.indexOfLast(predicate: (Long) -> Boolean): Int

/** Use `LongArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val LongArray.indices: IntRange

/** Use `LongArray.intersect(other: Iterable<Long>)` to obtain `Set<Long>`.
 * @see kotlin.collections.intersect */
fun LongArray.intersect(other: Iterable<Long>): Set<Long>

/** Use `LongArray.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun LongArray.isEmpty(): Boolean

/** Use `LongArray.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun LongArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun LongArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> LongArray.isSortedBy(selector: (Long) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> LongArray.isSortedByDescending(selector: (Long) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun LongArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun LongArray.isSortedWith(comparator: Comparator<in Long>): Boolean

/** Use `LongArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Long) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> LongArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Long) -> CharSequence? = null): A

/** Use `LongArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Long) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun LongArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Long) -> CharSequence? = null): String

/** Use `LongArray.last()` to obtain `Long`.
 * @see kotlin.collections.last */
fun LongArray.last(): Long

/** Use `LongArray.last(predicate: (Long) -> Boolean)` to obtain `Long`.
 * @see kotlin.collections.last */
fun LongArray.last(predicate: (Long) -> Boolean): Long

/** Use `LongArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val LongArray.lastIndex: Int

/** Use `LongArray.lastIndexOf(element: Long)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun LongArray.lastIndexOf(element: Long): Int

/** Use `LongArray.lastOrNull()` to obtain `Long?`.
 * @see kotlin.collections.lastOrNull */
fun LongArray.lastOrNull(): Long?

/** Use `LongArray.lastOrNull(predicate: (Long) -> Boolean)` to obtain `Long?`.
 * @see kotlin.collections.lastOrNull */
fun LongArray.lastOrNull(predicate: (Long) -> Boolean): Long?

/** Use `LongArray.map(transform: (Long) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> LongArray.map(transform: (Long) -> R): List<R>

/** Use `LongArray.mapIndexed(transform: (index: Int, Long) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> LongArray.mapIndexed(transform: (index: Int, Long) -> R): List<R>

/** Use `LongArray.mapIndexedTo(destination: C, transform: (index: Int, Long) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> LongArray.mapIndexedTo(destination: C, transform: (index: Int, Long) -> R): C

/** Use `LongArray.mapTo(destination: C, transform: (Long) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> LongArray.mapTo(destination: C, transform: (Long) -> R): C

/** Use `LongArray.max()` to obtain `Long`.
 * @see kotlin.collections.max */
fun LongArray.max(): Long

/** Use `LongArray.max()` to obtain `Long?`.
 * @see kotlin.collections.max */
fun LongArray.max(): Long?

/** Use `LongArray.maxBy(selector: (Long) -> R)` to obtain `Long`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> LongArray.maxBy(selector: (Long) -> R): Long

/** Use `LongArray.maxBy(selector: (Long) -> R)` to obtain `Long?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> LongArray.maxBy(selector: (Long) -> R): Long?

/** Use `LongArray.maxByOrNull(selector: (Long) -> R)` to obtain `Long?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> LongArray.maxByOrNull(selector: (Long) -> R): Long?

/** Use `LongArray.maxOf(selector: (Long) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun LongArray.maxOf(selector: (Long) -> Double): Double

/** Use `LongArray.maxOf(selector: (Long) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun LongArray.maxOf(selector: (Long) -> Float): Float

/** Use `LongArray.maxOf(selector: (Long) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> LongArray.maxOf(selector: (Long) -> R): R

/** Use `LongArray.maxOfOrNull(selector: (Long) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun LongArray.maxOfOrNull(selector: (Long) -> Double): Double?

/** Use `LongArray.maxOfOrNull(selector: (Long) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun LongArray.maxOfOrNull(selector: (Long) -> Float): Float?

/** Use `LongArray.maxOfOrNull(selector: (Long) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> LongArray.maxOfOrNull(selector: (Long) -> R): R?

/** Use `LongArray.maxOfWith(comparator: Comparator<in R>, selector: (Long) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> LongArray.maxOfWith(comparator: Comparator<in R>, selector: (Long) -> R): R

/** Use `LongArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Long) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> LongArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Long) -> R): R?

/** Use `LongArray.maxOrNull()` to obtain `Long?`.
 * @see kotlin.collections.maxOrNull */
fun LongArray.maxOrNull(): Long?

/** Use `LongArray.maxWith(comparator: Comparator<in Long>)` to obtain `Long`.
 * @see kotlin.collections.maxWith */
fun LongArray.maxWith(comparator: Comparator<in Long>): Long

/** Use `LongArray.maxWith(comparator: Comparator<in Long>)` to obtain `Long?`.
 * @see kotlin.collections.maxWith */
fun LongArray.maxWith(comparator: Comparator<in Long>): Long?

/** Use `LongArray.maxWithOrNull(comparator: Comparator<in Long>)` to obtain `Long?`.
 * @see kotlin.collections.maxWithOrNull */
fun LongArray.maxWithOrNull(comparator: Comparator<in Long>): Long?

/** Use `LongArray.min()` to obtain `Long`.
 * @see kotlin.collections.min */
fun LongArray.min(): Long

/** Use `LongArray.min()` to obtain `Long?`.
 * @see kotlin.collections.min */
fun LongArray.min(): Long?

/** Use `LongArray.minBy(selector: (Long) -> R)` to obtain `Long`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> LongArray.minBy(selector: (Long) -> R): Long

/** Use `LongArray.minBy(selector: (Long) -> R)` to obtain `Long?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> LongArray.minBy(selector: (Long) -> R): Long?

/** Use `LongArray.minByOrNull(selector: (Long) -> R)` to obtain `Long?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> LongArray.minByOrNull(selector: (Long) -> R): Long?

/** Use `LongArray.minOf(selector: (Long) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun LongArray.minOf(selector: (Long) -> Double): Double

/** Use `LongArray.minOf(selector: (Long) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun LongArray.minOf(selector: (Long) -> Float): Float

/** Use `LongArray.minOf(selector: (Long) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> LongArray.minOf(selector: (Long) -> R): R

/** Use `LongArray.minOfOrNull(selector: (Long) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun LongArray.minOfOrNull(selector: (Long) -> Double): Double?

/** Use `LongArray.minOfOrNull(selector: (Long) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun LongArray.minOfOrNull(selector: (Long) -> Float): Float?

/** Use `LongArray.minOfOrNull(selector: (Long) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> LongArray.minOfOrNull(selector: (Long) -> R): R?

/** Use `LongArray.minOfWith(comparator: Comparator<in R>, selector: (Long) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> LongArray.minOfWith(comparator: Comparator<in R>, selector: (Long) -> R): R

/** Use `LongArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Long) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> LongArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Long) -> R): R?

/** Use `LongArray.minOrNull()` to obtain `Long?`.
 * @see kotlin.collections.minOrNull */
fun LongArray.minOrNull(): Long?

/** Use `LongArray.minWith(comparator: Comparator<in Long>)` to obtain `Long`.
 * @see kotlin.collections.minWith */
fun LongArray.minWith(comparator: Comparator<in Long>): Long

/** Use `LongArray.minWith(comparator: Comparator<in Long>)` to obtain `Long?`.
 * @see kotlin.collections.minWith */
fun LongArray.minWith(comparator: Comparator<in Long>): Long?

/** Use `LongArray.minWithOrNull(comparator: Comparator<in Long>)` to obtain `Long?`.
 * @see kotlin.collections.minWithOrNull */
fun LongArray.minWithOrNull(comparator: Comparator<in Long>): Long?

/** Use `LongArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun LongArray.none(): Boolean

/** Use `LongArray.none(predicate: (Long) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun LongArray.none(predicate: (Long) -> Boolean): Boolean

/** Use `LongArray.onEach(action: (Long) -> Unit)` to obtain `LongArray`.
 * @see kotlin.collections.onEach */
fun LongArray.onEach(action: (Long) -> Unit): LongArray

/** Use `LongArray.onEachIndexed(action: (index: Int, Long) -> Unit)` to obtain `LongArray`.
 * @see kotlin.collections.onEachIndexed */
fun LongArray.onEachIndexed(action: (index: Int, Long) -> Unit): LongArray

/** Use `LongArray.partition(predicate: (Long) -> Boolean)` to obtain `Pair<List<Long>, List<Long>>`.
 * @see kotlin.collections.partition */
fun LongArray.partition(predicate: (Long) -> Boolean): Pair<List<Long>, List<Long>>

/** Use `LongArray.plus(element: Long)` to obtain `LongArray`.
 * @see kotlin.collections.plus */
fun LongArray.plus(element: Long): LongArray

/** Use `LongArray.plus(elements: Collection<Long>)` to obtain `LongArray`.
 * @see kotlin.collections.plus */
fun LongArray.plus(elements: Collection<Long>): LongArray

/** Use `LongArray.plus(elements: LongArray)` to obtain `LongArray`.
 * @see kotlin.collections.plus */
fun LongArray.plus(elements: LongArray): LongArray

/** Use `LongArray.random()` to obtain `Long`.
 * @see kotlin.collections.random */
fun LongArray.random(): Long

/** Use `LongArray.random(random: Random)` to obtain `Long`.
 * @see kotlin.collections.random */
fun LongArray.random(random: Random): Long

/** Use `LongArray.randomOrNull()` to obtain `Long?`.
 * @see kotlin.collections.randomOrNull */
fun LongArray.randomOrNull(): Long?

/** Use `LongArray.randomOrNull(random: Random)` to obtain `Long?`.
 * @see kotlin.collections.randomOrNull */
fun LongArray.randomOrNull(random: Random): Long?

/** Use `LongArray.reduce(operation: (acc: Long, Long) -> Long)` to obtain `Long`.
 * @see kotlin.collections.reduce */
fun LongArray.reduce(operation: (acc: Long, Long) -> Long): Long

/** Use `LongArray.reduceIndexed(operation: (index: Int, acc: Long, Long) -> Long)` to obtain `Long`.
 * @see kotlin.collections.reduceIndexed */
fun LongArray.reduceIndexed(operation: (index: Int, acc: Long, Long) -> Long): Long

/** Use `LongArray.reduceIndexedOrNull(operation: (index: Int, acc: Long, Long) -> Long)` to obtain `Long?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun LongArray.reduceIndexedOrNull(operation: (index: Int, acc: Long, Long) -> Long): Long?

/** Use `LongArray.reduceOrNull(operation: (acc: Long, Long) -> Long)` to obtain `Long?`.
 * @see kotlin.collections.reduceOrNull */
fun LongArray.reduceOrNull(operation: (acc: Long, Long) -> Long): Long?

/** Use `LongArray.reduceRight(operation: (Long, acc: Long) -> Long)` to obtain `Long`.
 * @see kotlin.collections.reduceRight */
fun LongArray.reduceRight(operation: (Long, acc: Long) -> Long): Long

/** Use `LongArray.reduceRightIndexed(operation: (index: Int, Long, acc: Long) -> Long)` to obtain `Long`.
 * @see kotlin.collections.reduceRightIndexed */
fun LongArray.reduceRightIndexed(operation: (index: Int, Long, acc: Long) -> Long): Long

/** Use `LongArray.reduceRightIndexedOrNull(operation: (index: Int, Long, acc: Long) -> Long)` to obtain `Long?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun LongArray.reduceRightIndexedOrNull(operation: (index: Int, Long, acc: Long) -> Long): Long?

/** Use `LongArray.reduceRightOrNull(operation: (Long, acc: Long) -> Long)` to obtain `Long?`.
 * @see kotlin.collections.reduceRightOrNull */
fun LongArray.reduceRightOrNull(operation: (Long, acc: Long) -> Long): Long?

/** Use `LongArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun LongArray.reverse(): Unit

/** Use `LongArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun LongArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `LongArray.reversed()` to obtain `List<Long>`.
 * @see kotlin.collections.reversed */
fun LongArray.reversed(): List<Long>

/** Use `LongArray.reversedArray()` to obtain `LongArray`.
 * @see kotlin.collections.reversedArray */
fun LongArray.reversedArray(): LongArray

/** Use `LongArray.runningFold(initial: R, operation: (acc: R, Long) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> LongArray.runningFold(initial: R, operation: (acc: R, Long) -> R): List<R>

/** Use `LongArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Long) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> LongArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Long) -> R): List<R>

/** Use `LongArray.runningReduce(operation: (acc: Long, Long) -> Long)` to obtain `List<Long>`.
 * @see kotlin.collections.runningReduce */
fun LongArray.runningReduce(operation: (acc: Long, Long) -> Long): List<Long>

/** Use `LongArray.runningReduceIndexed(operation: (index: Int, acc: Long, Long) -> Long)` to obtain `List<Long>`.
 * @see kotlin.collections.runningReduceIndexed */
fun LongArray.runningReduceIndexed(operation: (index: Int, acc: Long, Long) -> Long): List<Long>

/** Use `LongArray.scan(initial: R, operation: (acc: R, Long) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> LongArray.scan(initial: R, operation: (acc: R, Long) -> R): List<R>

/** Use `LongArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Long) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> LongArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Long) -> R): List<R>

/** Use `LongArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun LongArray.shuffle(): Unit

/** Use `LongArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun LongArray.shuffle(random: Random): Unit

/** Use `LongArray.single()` to obtain `Long`.
 * @see kotlin.collections.single */
fun LongArray.single(): Long

/** Use `LongArray.single(predicate: (Long) -> Boolean)` to obtain `Long`.
 * @see kotlin.collections.single */
fun LongArray.single(predicate: (Long) -> Boolean): Long

/** Use `LongArray.singleOrNull()` to obtain `Long?`.
 * @see kotlin.collections.singleOrNull */
fun LongArray.singleOrNull(): Long?

/** Use `LongArray.singleOrNull(predicate: (Long) -> Boolean)` to obtain `Long?`.
 * @see kotlin.collections.singleOrNull */
fun LongArray.singleOrNull(predicate: (Long) -> Boolean): Long?

/** Use `LongArray.slice(indices: IntRange)` to obtain `List<Long>`.
 * @see kotlin.collections.slice */
fun LongArray.slice(indices: IntRange): List<Long>

/** Use `LongArray.slice(indices: Iterable<Int>)` to obtain `List<Long>`.
 * @see kotlin.collections.slice */
fun LongArray.slice(indices: Iterable<Int>): List<Long>

/** Use `LongArray.sliceArray(indices: Collection<Int>)` to obtain `LongArray`.
 * @see kotlin.collections.sliceArray */
fun LongArray.sliceArray(indices: Collection<Int>): LongArray

/** Use `LongArray.sliceArray(indices: IntRange)` to obtain `LongArray`.
 * @see kotlin.collections.sliceArray */
fun LongArray.sliceArray(indices: IntRange): LongArray

/** Use `LongArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun LongArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `LongArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun LongArray.sort(): Unit

/** Use `LongArray.sort(noinline comparison: (a: Long, b: Long) -> Int)` for its side effects.
 * @see kotlin.collections.sort */
fun LongArray.sort(noinline comparison: (a: Long, b: Long) -> Int): Unit

/** Use `LongArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun LongArray.sortDescending(): Unit

/** Use `LongArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun LongArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `LongArray.sorted()` to obtain `List<Long>`.
 * @see kotlin.collections.sorted */
fun LongArray.sorted(): List<Long>

/** Use `LongArray.sortedArray()` to obtain `LongArray`.
 * @see kotlin.collections.sortedArray */
fun LongArray.sortedArray(): LongArray

/** Use `LongArray.sortedArrayDescending()` to obtain `LongArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun LongArray.sortedArrayDescending(): LongArray

/** Use `LongArray.sortedBy(crossinline selector: (Long) -> R?)` to obtain `List<Long>`.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> LongArray.sortedBy(crossinline selector: (Long) -> R?): List<Long>

/** Use `LongArray.sortedByDescending(crossinline selector: (Long) -> R?)` to obtain `List<Long>`.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> LongArray.sortedByDescending(crossinline selector: (Long) -> R?): List<Long>

/** Use `LongArray.sortedDescending()` to obtain `List<Long>`.
 * @see kotlin.collections.sortedDescending */
fun LongArray.sortedDescending(): List<Long>

/** Use `LongArray.sortedWith(comparator: Comparator<in Long>)` to obtain `List<Long>`.
 * @see kotlin.collections.sortedWith */
fun LongArray.sortedWith(comparator: Comparator<in Long>): List<Long>

/** Use `LongArray.subtract(other: Iterable<Long>)` to obtain `Set<Long>`.
 * @see kotlin.collections.subtract */
fun LongArray.subtract(other: Iterable<Long>): Set<Long>

/** Use `LongArray.sum()` to obtain `Long`.
 * @see kotlin.collections.sum */
fun LongArray.sum(): Long

/** Use `LongArray.sumBy(selector: (Long) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun LongArray.sumBy(selector: (Long) -> Int): Int

/** Use `LongArray.sumByDouble(selector: (Long) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun LongArray.sumByDouble(selector: (Long) -> Double): Double

/** Use `LongArray.sumOf(selector: (Long) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun LongArray.sumOf(selector: (Long) -> Double): Double

/** Use `LongArray.sumOf(selector: (Long) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun LongArray.sumOf(selector: (Long) -> Int): Int

/** Use `LongArray.sumOf(selector: (Long) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun LongArray.sumOf(selector: (Long) -> Long): Long

/** Use `LongArray.sumOf(selector: (Long) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun LongArray.sumOf(selector: (Long) -> UInt): UInt

/** Use `LongArray.sumOf(selector: (Long) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun LongArray.sumOf(selector: (Long) -> ULong): ULong

/** Use `LongArray.sumOf(selector: (Long) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun LongArray.sumOf(selector: (Long) -> BigDecimal): BigDecimal

/** Use `LongArray.sumOf(selector: (Long) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun LongArray.sumOf(selector: (Long) -> BigInteger): BigInteger

/** Use `LongArray.take(n: Int)` to obtain `List<Long>`.
 * @see kotlin.collections.take */
fun LongArray.take(n: Int): List<Long>

/** Use `LongArray.takeLast(n: Int)` to obtain `List<Long>`.
 * @see kotlin.collections.takeLast */
fun LongArray.takeLast(n: Int): List<Long>

/** Use `LongArray.takeLastWhile(predicate: (Long) -> Boolean)` to obtain `List<Long>`.
 * @see kotlin.collections.takeLastWhile */
fun LongArray.takeLastWhile(predicate: (Long) -> Boolean): List<Long>

/** Use `LongArray.takeWhile(predicate: (Long) -> Boolean)` to obtain `List<Long>`.
 * @see kotlin.collections.takeWhile */
fun LongArray.takeWhile(predicate: (Long) -> Boolean): List<Long>

/** Use `LongArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Long>> LongArray.toCollection(destination: C): C

/** Use `LongArray.toHashSet()` to obtain `HashSet<Long>`.
 * @see kotlin.collections.toHashSet */
fun LongArray.toHashSet(): HashSet<Long>

/** Use `LongArray.toList()` to obtain `List<Long>`.
 * @see kotlin.collections.toList */
fun LongArray.toList(): List<Long>

/** Use `LongArray.toMutableList()` to obtain `MutableList<Long>`.
 * @see kotlin.collections.toMutableList */
fun LongArray.toMutableList(): MutableList<Long>

/** Use `LongArray.toMutableSet()` to obtain `MutableSet<Long>`.
 * @see kotlin.collections.toMutableSet */
fun LongArray.toMutableSet(): MutableSet<Long>

/** Use `LongArray.toSet()` to obtain `Set<Long>`.
 * @see kotlin.collections.toSet */
fun LongArray.toSet(): Set<Long>

/** Use `LongArray.toSortedSet()` to obtain `SortedSet<Long>`.
 * @see kotlin.collections.toSortedSet */
fun LongArray.toSortedSet(): SortedSet<Long>

/** Use `LongArray.toTypedArray()` to obtain `Array<Long>`.
 * @see kotlin.collections.toTypedArray */
fun LongArray.toTypedArray(): Array<Long>

/** Returns an array of type ULongArray, which is a copy of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toULongArray */
fun LongArray.toULongArray(): ULongArray

/** Use `LongArray.union(other: Iterable<Long>)` to obtain `Set<Long>`.
 * @see kotlin.collections.union */
fun LongArray.union(other: Iterable<Long>): Set<Long>

/** Use `LongArray.withIndex()` to obtain `Iterable<IndexedValue<Long>>`.
 * @see kotlin.collections.withIndex */
fun LongArray.withIndex(): Iterable<IndexedValue<Long>>

/** Use `LongArray.zip(other: Array<out R>)` to obtain `List<Pair<Long, R>>`.
 * @see kotlin.collections.zip */
fun <R> LongArray.zip(other: Array<out R>): List<Pair<Long, R>>

/** Use `LongArray.zip(other: LongArray)` to obtain `List<Pair<Long, Long>>`.
 * @see kotlin.collections.zip */
fun LongArray.zip(other: LongArray): List<Pair<Long, Long>>

/** Use `LongArray.zip(other: Array<out R>, transform: (a: Long, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> LongArray.zip(other: Array<out R>, transform: (a: Long, b: R) -> V): List<V>

/** Use `LongArray.zip(other: Iterable<R>)` to obtain `List<Pair<Long, R>>`.
 * @see kotlin.collections.zip */
fun <R> LongArray.zip(other: Iterable<R>): List<Pair<Long, R>>

/** Use `LongArray.zip(other: Iterable<R>, transform: (a: Long, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> LongArray.zip(other: Iterable<R>, transform: (a: Long, b: R) -> V): List<V>

/** Use `LongArray.zip(other: LongArray, transform: (a: Long, b: Long) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> LongArray.zip(other: LongArray, transform: (a: Long, b: Long) -> V): List<V>
