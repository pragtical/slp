package kotlin.collections

/** Use `ShortArray.all(predicate: (Short) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun ShortArray.all(predicate: (Short) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun ShortArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> ShortArray.allDistinctBy(selector: (Short) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun ShortArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> ShortArray.allEqualBy(selector: (Short) -> K): Boolean

/** Use `ShortArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun ShortArray.any(): Boolean

/** Use `ShortArray.any(predicate: (Short) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun ShortArray.any(predicate: (Short) -> Boolean): Boolean

/** Use `ShortArray.asIterable()` to obtain `Iterable<Short>`.
 * @see kotlin.collections.asIterable */
fun ShortArray.asIterable(): Iterable<Short>

/** Use `ShortArray.asList()` to obtain `List<Short>`.
 * @see kotlin.collections.asList */
fun ShortArray.asList(): List<Short>

/** Use `ShortArray.asSequence()` to obtain `Sequence<Short>`.
 * @see kotlin.collections.asSequence */
fun ShortArray.asSequence(): Sequence<Short>

/** Use `ShortArray.associate(transform: (Short) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <K, V> ShortArray.associate(transform: (Short) -> Pair<K, V>): Map<K, V>

/** Use `ShortArray.associateBy(keySelector: (Short) -> K)` to obtain `Map<K, Short>`.
 * @see kotlin.collections.associateBy */
fun <K> ShortArray.associateBy(keySelector: (Short) -> K): Map<K, Short>

/** Use `ShortArray.associateBy(keySelector: (Short) -> K, valueTransform: (Short) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <K, V> ShortArray.associateBy(keySelector: (Short) -> K, valueTransform: (Short) -> V): Map<K, V>

/** Use `ShortArray.associateByTo(destination: M, keySelector: (Short) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Short>> ShortArray.associateByTo(destination: M, keySelector: (Short) -> K): M

/** Use `ShortArray.associateByTo(destination: M, keySelector: (Short) -> K, valueTransform: (Short) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> ShortArray.associateByTo(destination: M, keySelector: (Short) -> K, valueTransform: (Short) -> V): M

/** Use `ShortArray.associateTo(destination: M, transform: (Short) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> ShortArray.associateTo(destination: M, transform: (Short) -> Pair<K, V>): M

/** Use `ShortArray.associateWith(valueSelector: (Short) -> V)` to obtain `Map<Short, V>`.
 * @see kotlin.collections.associateWith */
fun <V> ShortArray.associateWith(valueSelector: (Short) -> V): Map<Short, V>

/** Use `ShortArray.associateWithTo(destination: M, valueSelector: (Short) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Short, in V>> ShortArray.associateWithTo(destination: M, valueSelector: (Short) -> V): M

/** Returns an array of type UShortArray, which is a view of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asUShortArray */
fun ShortArray.asUShortArray(): UShortArray

/** Use `ShortArray.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun ShortArray.average(): Double

/** Use `ShortArray.binarySearch(element: Short, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun ShortArray.binarySearch(element: Short, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `ShortArray.component1()` to obtain `Short`.
 * @see kotlin.collections.component1 */
fun ShortArray.component1(): Short

/** Use `ShortArray.component2()` to obtain `Short`.
 * @see kotlin.collections.component2 */
fun ShortArray.component2(): Short

/** Use `ShortArray.component3()` to obtain `Short`.
 * @see kotlin.collections.component3 */
fun ShortArray.component3(): Short

/** Use `ShortArray.component4()` to obtain `Short`.
 * @see kotlin.collections.component4 */
fun ShortArray.component4(): Short

/** Use `ShortArray.component5()` to obtain `Short`.
 * @see kotlin.collections.component5 */
fun ShortArray.component5(): Short

/** Use `ShortArray.contains(element: Short)` to obtain `Boolean`.
 * @see kotlin.collections.contains */
fun ShortArray.contains(element: Short): Boolean

/** Use `ShortArray?.contentEquals(other: ShortArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun ShortArray?.contentEquals(other: ShortArray?): Boolean

/** Use `ShortArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun ShortArray?.contentHashCode(): Int

/** Use `ShortArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun ShortArray?.contentToString(): String

/** Use `ShortArray.copyInto(destination: ShortArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `ShortArray`.
 * @see kotlin.collections.copyInto */
fun ShortArray.copyInto(destination: ShortArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): ShortArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun ShortArray.copyOf(newSize: Int, init: (Int) -> Short): ShortArray

/** Use `ShortArray.copyOf()` to obtain `ShortArray`.
 * @see kotlin.collections.copyOf */
fun ShortArray.copyOf(): ShortArray

/** Use `ShortArray.copyOf(newSize: Int)` to obtain `ShortArray`.
 * @see kotlin.collections.copyOf */
fun ShortArray.copyOf(newSize: Int): ShortArray

/** Use `ShortArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `ShortArray`.
 * @see kotlin.collections.copyOfRange */
fun ShortArray.copyOfRange(fromIndex: Int, toIndex: Int): ShortArray

/** Use `ShortArray.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun ShortArray.count(): Int

/** Use `ShortArray.count(predicate: (Short) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun ShortArray.count(predicate: (Short) -> Boolean): Int

/** Use `ShortArray.distinct()` to obtain `List<Short>`.
 * @see kotlin.collections.distinct */
fun ShortArray.distinct(): List<Short>

/** Use `ShortArray.distinctBy(selector: (Short) -> K)` to obtain `List<Short>`.
 * @see kotlin.collections.distinctBy */
fun <K> ShortArray.distinctBy(selector: (Short) -> K): List<Short>

/** Use `ShortArray.drop(n: Int)` to obtain `List<Short>`.
 * @see kotlin.collections.drop */
fun ShortArray.drop(n: Int): List<Short>

/** Use `ShortArray.dropLast(n: Int)` to obtain `List<Short>`.
 * @see kotlin.collections.dropLast */
fun ShortArray.dropLast(n: Int): List<Short>

/** Use `ShortArray.dropLastWhile(predicate: (Short) -> Boolean)` to obtain `List<Short>`.
 * @see kotlin.collections.dropLastWhile */
fun ShortArray.dropLastWhile(predicate: (Short) -> Boolean): List<Short>

/** Use `ShortArray.dropWhile(predicate: (Short) -> Boolean)` to obtain `List<Short>`.
 * @see kotlin.collections.dropWhile */
fun ShortArray.dropWhile(predicate: (Short) -> Boolean): List<Short>

/** Use `ShortArray.elementAt(index: Int)` to obtain `Short`.
 * @see kotlin.collections.elementAt */
fun ShortArray.elementAt(index: Int): Short

/** Use `ShortArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Short)` to obtain `Short`.
 * @see kotlin.collections.elementAtOrElse */
fun ShortArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Short): Short

/** Use `ShortArray.elementAtOrNull(index: Int)` to obtain `Short?`.
 * @see kotlin.collections.elementAtOrNull */
fun ShortArray.elementAtOrNull(index: Int): Short?

/** Use `ShortArray.fill(element: Short, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun ShortArray.fill(element: Short, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `ShortArray.filter(predicate: (Short) -> Boolean)` to obtain `List<Short>`.
 * @see kotlin.collections.filter */
fun ShortArray.filter(predicate: (Short) -> Boolean): List<Short>

/** Use `ShortArray.filterIndexed(predicate: (index: Int, Short) -> Boolean)` to obtain `List<Short>`.
 * @see kotlin.collections.filterIndexed */
fun ShortArray.filterIndexed(predicate: (index: Int, Short) -> Boolean): List<Short>

/** Use `ShortArray.filterIndexedTo(destination: C, predicate: (index: Int, Short) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Short>> ShortArray.filterIndexedTo(destination: C, predicate: (index: Int, Short) -> Boolean): C

/** Use `ShortArray.filterNot(predicate: (Short) -> Boolean)` to obtain `List<Short>`.
 * @see kotlin.collections.filterNot */
fun ShortArray.filterNot(predicate: (Short) -> Boolean): List<Short>

/** Use `ShortArray.filterNotTo(destination: C, predicate: (Short) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Short>> ShortArray.filterNotTo(destination: C, predicate: (Short) -> Boolean): C

/** Use `ShortArray.filterTo(destination: C, predicate: (Short) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Short>> ShortArray.filterTo(destination: C, predicate: (Short) -> Boolean): C

/** Use `ShortArray.find(predicate: (Short) -> Boolean)` to obtain `Short?`.
 * @see kotlin.collections.find */
fun ShortArray.find(predicate: (Short) -> Boolean): Short?

/** Use `ShortArray.findLast(predicate: (Short) -> Boolean)` to obtain `Short?`.
 * @see kotlin.collections.findLast */
fun ShortArray.findLast(predicate: (Short) -> Boolean): Short?

/** Use `ShortArray.first()` to obtain `Short`.
 * @see kotlin.collections.first */
fun ShortArray.first(): Short

/** Use `ShortArray.first(predicate: (Short) -> Boolean)` to obtain `Short`.
 * @see kotlin.collections.first */
fun ShortArray.first(predicate: (Short) -> Boolean): Short

/** Use `ShortArray.firstOrNull()` to obtain `Short?`.
 * @see kotlin.collections.firstOrNull */
fun ShortArray.firstOrNull(): Short?

/** Use `ShortArray.firstOrNull(predicate: (Short) -> Boolean)` to obtain `Short?`.
 * @see kotlin.collections.firstOrNull */
fun ShortArray.firstOrNull(predicate: (Short) -> Boolean): Short?

/** Use `ShortArray.flatMap(transform: (Short) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> ShortArray.flatMap(transform: (Short) -> Iterable<R>): List<R>

/** Use `ShortArray.flatMapIndexed(transform: (index: Int, Short) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> ShortArray.flatMapIndexed(transform: (index: Int, Short) -> Iterable<R>): List<R>

/** Use `ShortArray.flatMapIndexedTo(destination: C, transform: (index: Int, Short) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> ShortArray.flatMapIndexedTo(destination: C, transform: (index: Int, Short) -> Iterable<R>): C

/** Use `ShortArray.flatMapTo(destination: C, transform: (Short) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> ShortArray.flatMapTo(destination: C, transform: (Short) -> Iterable<R>): C

/** Use `ShortArray.fold(initial: R, operation: (acc: R, Short) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> ShortArray.fold(initial: R, operation: (acc: R, Short) -> R): R

/** Use `ShortArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Short) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> ShortArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Short) -> R): R

/** Use `ShortArray.foldRight(initial: R, operation: (Short, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> ShortArray.foldRight(initial: R, operation: (Short, acc: R) -> R): R

/** Use `ShortArray.foldRightIndexed(initial: R, operation: (index: Int, Short, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> ShortArray.foldRightIndexed(initial: R, operation: (index: Int, Short, acc: R) -> R): R

/** Use `ShortArray.forEach(action: (Short) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun ShortArray.forEach(action: (Short) -> Unit): Unit

/** Use `ShortArray.forEachIndexed(action: (index: Int, Short) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun ShortArray.forEachIndexed(action: (index: Int, Short) -> Unit): Unit

/** Use `ShortArray.getOrElse(index: Int, defaultValue: (Int) -> Short)` to obtain `Short`.
 * @see kotlin.collections.getOrElse */
fun ShortArray.getOrElse(index: Int, defaultValue: (Int) -> Short): Short

/** Use `ShortArray.getOrNull(index: Int)` to obtain `Short?`.
 * @see kotlin.collections.getOrNull */
fun ShortArray.getOrNull(index: Int): Short?

/** Use `ShortArray.groupBy(keySelector: (Short) -> K)` to obtain `Map<K, List<Short>>`.
 * @see kotlin.collections.groupBy */
fun <K> ShortArray.groupBy(keySelector: (Short) -> K): Map<K, List<Short>>

/** Use `ShortArray.groupBy(keySelector: (Short) -> K, valueTransform: (Short) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> ShortArray.groupBy(keySelector: (Short) -> K, valueTransform: (Short) -> V): Map<K, List<V>>

/** Use `ShortArray.groupByTo(destination: M, keySelector: (Short) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Short>>> ShortArray.groupByTo(destination: M, keySelector: (Short) -> K): M

/** Use `ShortArray.groupByTo(destination: M, keySelector: (Short) -> K, valueTransform: (Short) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> ShortArray.groupByTo(destination: M, keySelector: (Short) -> K, valueTransform: (Short) -> V): M

/** Use `ShortArray.indexOf(element: Short)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun ShortArray.indexOf(element: Short): Int

/** Use `ShortArray.indexOfFirst(predicate: (Short) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun ShortArray.indexOfFirst(predicate: (Short) -> Boolean): Int

/** Use `ShortArray.indexOfLast(predicate: (Short) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun ShortArray.indexOfLast(predicate: (Short) -> Boolean): Int

/** Use `ShortArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val ShortArray.indices: IntRange

/** Use `ShortArray.intersect(other: Iterable<Short>)` to obtain `Set<Short>`.
 * @see kotlin.collections.intersect */
fun ShortArray.intersect(other: Iterable<Short>): Set<Short>

/** Use `ShortArray.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun ShortArray.isEmpty(): Boolean

/** Use `ShortArray.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun ShortArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun ShortArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> ShortArray.isSortedBy(selector: (Short) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> ShortArray.isSortedByDescending(selector: (Short) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun ShortArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun ShortArray.isSortedWith(comparator: Comparator<in Short>): Boolean

/** Use `ShortArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Short) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> ShortArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Short) -> CharSequence? = null): A

/** Use `ShortArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Short) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun ShortArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Short) -> CharSequence? = null): String

/** Use `ShortArray.last()` to obtain `Short`.
 * @see kotlin.collections.last */
fun ShortArray.last(): Short

/** Use `ShortArray.last(predicate: (Short) -> Boolean)` to obtain `Short`.
 * @see kotlin.collections.last */
fun ShortArray.last(predicate: (Short) -> Boolean): Short

/** Use `ShortArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val ShortArray.lastIndex: Int

/** Use `ShortArray.lastIndexOf(element: Short)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun ShortArray.lastIndexOf(element: Short): Int

/** Use `ShortArray.lastOrNull()` to obtain `Short?`.
 * @see kotlin.collections.lastOrNull */
fun ShortArray.lastOrNull(): Short?

/** Use `ShortArray.lastOrNull(predicate: (Short) -> Boolean)` to obtain `Short?`.
 * @see kotlin.collections.lastOrNull */
fun ShortArray.lastOrNull(predicate: (Short) -> Boolean): Short?

/** Use `ShortArray.map(transform: (Short) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> ShortArray.map(transform: (Short) -> R): List<R>

/** Use `ShortArray.mapIndexed(transform: (index: Int, Short) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> ShortArray.mapIndexed(transform: (index: Int, Short) -> R): List<R>

/** Use `ShortArray.mapIndexedTo(destination: C, transform: (index: Int, Short) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> ShortArray.mapIndexedTo(destination: C, transform: (index: Int, Short) -> R): C

/** Use `ShortArray.mapTo(destination: C, transform: (Short) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> ShortArray.mapTo(destination: C, transform: (Short) -> R): C

/** Use `ShortArray.max()` to obtain `Short`.
 * @see kotlin.collections.max */
fun ShortArray.max(): Short

/** Use `ShortArray.max()` to obtain `Short?`.
 * @see kotlin.collections.max */
fun ShortArray.max(): Short?

/** Use `ShortArray.maxBy(selector: (Short) -> R)` to obtain `Short`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> ShortArray.maxBy(selector: (Short) -> R): Short

/** Use `ShortArray.maxBy(selector: (Short) -> R)` to obtain `Short?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> ShortArray.maxBy(selector: (Short) -> R): Short?

/** Use `ShortArray.maxByOrNull(selector: (Short) -> R)` to obtain `Short?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> ShortArray.maxByOrNull(selector: (Short) -> R): Short?

/** Use `ShortArray.maxOf(selector: (Short) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun ShortArray.maxOf(selector: (Short) -> Double): Double

/** Use `ShortArray.maxOf(selector: (Short) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun ShortArray.maxOf(selector: (Short) -> Float): Float

/** Use `ShortArray.maxOf(selector: (Short) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> ShortArray.maxOf(selector: (Short) -> R): R

/** Use `ShortArray.maxOfOrNull(selector: (Short) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun ShortArray.maxOfOrNull(selector: (Short) -> Double): Double?

/** Use `ShortArray.maxOfOrNull(selector: (Short) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun ShortArray.maxOfOrNull(selector: (Short) -> Float): Float?

/** Use `ShortArray.maxOfOrNull(selector: (Short) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> ShortArray.maxOfOrNull(selector: (Short) -> R): R?

/** Use `ShortArray.maxOfWith(comparator: Comparator<in R>, selector: (Short) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> ShortArray.maxOfWith(comparator: Comparator<in R>, selector: (Short) -> R): R

/** Use `ShortArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Short) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> ShortArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Short) -> R): R?

/** Use `ShortArray.maxOrNull()` to obtain `Short?`.
 * @see kotlin.collections.maxOrNull */
fun ShortArray.maxOrNull(): Short?

/** Use `ShortArray.maxWith(comparator: Comparator<in Short>)` to obtain `Short`.
 * @see kotlin.collections.maxWith */
fun ShortArray.maxWith(comparator: Comparator<in Short>): Short

/** Use `ShortArray.maxWith(comparator: Comparator<in Short>)` to obtain `Short?`.
 * @see kotlin.collections.maxWith */
fun ShortArray.maxWith(comparator: Comparator<in Short>): Short?

/** Use `ShortArray.maxWithOrNull(comparator: Comparator<in Short>)` to obtain `Short?`.
 * @see kotlin.collections.maxWithOrNull */
fun ShortArray.maxWithOrNull(comparator: Comparator<in Short>): Short?

/** Use `ShortArray.min()` to obtain `Short`.
 * @see kotlin.collections.min */
fun ShortArray.min(): Short

/** Use `ShortArray.min()` to obtain `Short?`.
 * @see kotlin.collections.min */
fun ShortArray.min(): Short?

/** Use `ShortArray.minBy(selector: (Short) -> R)` to obtain `Short`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> ShortArray.minBy(selector: (Short) -> R): Short

/** Use `ShortArray.minBy(selector: (Short) -> R)` to obtain `Short?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> ShortArray.minBy(selector: (Short) -> R): Short?

/** Use `ShortArray.minByOrNull(selector: (Short) -> R)` to obtain `Short?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> ShortArray.minByOrNull(selector: (Short) -> R): Short?

/** Use `ShortArray.minOf(selector: (Short) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun ShortArray.minOf(selector: (Short) -> Double): Double

/** Use `ShortArray.minOf(selector: (Short) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun ShortArray.minOf(selector: (Short) -> Float): Float

/** Use `ShortArray.minOf(selector: (Short) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> ShortArray.minOf(selector: (Short) -> R): R

/** Use `ShortArray.minOfOrNull(selector: (Short) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun ShortArray.minOfOrNull(selector: (Short) -> Double): Double?

/** Use `ShortArray.minOfOrNull(selector: (Short) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun ShortArray.minOfOrNull(selector: (Short) -> Float): Float?

/** Use `ShortArray.minOfOrNull(selector: (Short) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> ShortArray.minOfOrNull(selector: (Short) -> R): R?

/** Use `ShortArray.minOfWith(comparator: Comparator<in R>, selector: (Short) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> ShortArray.minOfWith(comparator: Comparator<in R>, selector: (Short) -> R): R

/** Use `ShortArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Short) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> ShortArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Short) -> R): R?

/** Use `ShortArray.minOrNull()` to obtain `Short?`.
 * @see kotlin.collections.minOrNull */
fun ShortArray.minOrNull(): Short?

/** Use `ShortArray.minWith(comparator: Comparator<in Short>)` to obtain `Short`.
 * @see kotlin.collections.minWith */
fun ShortArray.minWith(comparator: Comparator<in Short>): Short

/** Use `ShortArray.minWith(comparator: Comparator<in Short>)` to obtain `Short?`.
 * @see kotlin.collections.minWith */
fun ShortArray.minWith(comparator: Comparator<in Short>): Short?

/** Use `ShortArray.minWithOrNull(comparator: Comparator<in Short>)` to obtain `Short?`.
 * @see kotlin.collections.minWithOrNull */
fun ShortArray.minWithOrNull(comparator: Comparator<in Short>): Short?

/** Use `ShortArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun ShortArray.none(): Boolean

/** Use `ShortArray.none(predicate: (Short) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun ShortArray.none(predicate: (Short) -> Boolean): Boolean

/** Use `ShortArray.onEach(action: (Short) -> Unit)` to obtain `ShortArray`.
 * @see kotlin.collections.onEach */
fun ShortArray.onEach(action: (Short) -> Unit): ShortArray

/** Use `ShortArray.onEachIndexed(action: (index: Int, Short) -> Unit)` to obtain `ShortArray`.
 * @see kotlin.collections.onEachIndexed */
fun ShortArray.onEachIndexed(action: (index: Int, Short) -> Unit): ShortArray

/** Use `ShortArray.partition(predicate: (Short) -> Boolean)` to obtain `Pair<List<Short>, List<Short>>`.
 * @see kotlin.collections.partition */
fun ShortArray.partition(predicate: (Short) -> Boolean): Pair<List<Short>, List<Short>>

/** Use `ShortArray.plus(element: Short)` to obtain `ShortArray`.
 * @see kotlin.collections.plus */
fun ShortArray.plus(element: Short): ShortArray

/** Use `ShortArray.plus(elements: Collection<Short>)` to obtain `ShortArray`.
 * @see kotlin.collections.plus */
fun ShortArray.plus(elements: Collection<Short>): ShortArray

/** Use `ShortArray.plus(elements: ShortArray)` to obtain `ShortArray`.
 * @see kotlin.collections.plus */
fun ShortArray.plus(elements: ShortArray): ShortArray

/** Use `ShortArray.random()` to obtain `Short`.
 * @see kotlin.collections.random */
fun ShortArray.random(): Short

/** Use `ShortArray.random(random: Random)` to obtain `Short`.
 * @see kotlin.collections.random */
fun ShortArray.random(random: Random): Short

/** Use `ShortArray.randomOrNull()` to obtain `Short?`.
 * @see kotlin.collections.randomOrNull */
fun ShortArray.randomOrNull(): Short?

/** Use `ShortArray.randomOrNull(random: Random)` to obtain `Short?`.
 * @see kotlin.collections.randomOrNull */
fun ShortArray.randomOrNull(random: Random): Short?

/** Use `ShortArray.reduce(operation: (acc: Short, Short) -> Short)` to obtain `Short`.
 * @see kotlin.collections.reduce */
fun ShortArray.reduce(operation: (acc: Short, Short) -> Short): Short

/** Use `ShortArray.reduceIndexed(operation: (index: Int, acc: Short, Short) -> Short)` to obtain `Short`.
 * @see kotlin.collections.reduceIndexed */
fun ShortArray.reduceIndexed(operation: (index: Int, acc: Short, Short) -> Short): Short

/** Use `ShortArray.reduceIndexedOrNull(operation: (index: Int, acc: Short, Short) -> Short)` to obtain `Short?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun ShortArray.reduceIndexedOrNull(operation: (index: Int, acc: Short, Short) -> Short): Short?

/** Use `ShortArray.reduceOrNull(operation: (acc: Short, Short) -> Short)` to obtain `Short?`.
 * @see kotlin.collections.reduceOrNull */
fun ShortArray.reduceOrNull(operation: (acc: Short, Short) -> Short): Short?

/** Use `ShortArray.reduceRight(operation: (Short, acc: Short) -> Short)` to obtain `Short`.
 * @see kotlin.collections.reduceRight */
fun ShortArray.reduceRight(operation: (Short, acc: Short) -> Short): Short

/** Use `ShortArray.reduceRightIndexed(operation: (index: Int, Short, acc: Short) -> Short)` to obtain `Short`.
 * @see kotlin.collections.reduceRightIndexed */
fun ShortArray.reduceRightIndexed(operation: (index: Int, Short, acc: Short) -> Short): Short

/** Use `ShortArray.reduceRightIndexedOrNull(operation: (index: Int, Short, acc: Short) -> Short)` to obtain `Short?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun ShortArray.reduceRightIndexedOrNull(operation: (index: Int, Short, acc: Short) -> Short): Short?

/** Use `ShortArray.reduceRightOrNull(operation: (Short, acc: Short) -> Short)` to obtain `Short?`.
 * @see kotlin.collections.reduceRightOrNull */
fun ShortArray.reduceRightOrNull(operation: (Short, acc: Short) -> Short): Short?

/** Use `ShortArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun ShortArray.reverse(): Unit

/** Use `ShortArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun ShortArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `ShortArray.reversed()` to obtain `List<Short>`.
 * @see kotlin.collections.reversed */
fun ShortArray.reversed(): List<Short>

/** Use `ShortArray.reversedArray()` to obtain `ShortArray`.
 * @see kotlin.collections.reversedArray */
fun ShortArray.reversedArray(): ShortArray

/** Use `ShortArray.runningFold(initial: R, operation: (acc: R, Short) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> ShortArray.runningFold(initial: R, operation: (acc: R, Short) -> R): List<R>

/** Use `ShortArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Short) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> ShortArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Short) -> R): List<R>

/** Use `ShortArray.runningReduce(operation: (acc: Short, Short) -> Short)` to obtain `List<Short>`.
 * @see kotlin.collections.runningReduce */
fun ShortArray.runningReduce(operation: (acc: Short, Short) -> Short): List<Short>

/** Use `ShortArray.runningReduceIndexed(operation: (index: Int, acc: Short, Short) -> Short)` to obtain `List<Short>`.
 * @see kotlin.collections.runningReduceIndexed */
fun ShortArray.runningReduceIndexed(operation: (index: Int, acc: Short, Short) -> Short): List<Short>

/** Use `ShortArray.scan(initial: R, operation: (acc: R, Short) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> ShortArray.scan(initial: R, operation: (acc: R, Short) -> R): List<R>

/** Use `ShortArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Short) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> ShortArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Short) -> R): List<R>

/** Use `ShortArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun ShortArray.shuffle(): Unit

/** Use `ShortArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun ShortArray.shuffle(random: Random): Unit

/** Use `ShortArray.single()` to obtain `Short`.
 * @see kotlin.collections.single */
fun ShortArray.single(): Short

/** Use `ShortArray.single(predicate: (Short) -> Boolean)` to obtain `Short`.
 * @see kotlin.collections.single */
fun ShortArray.single(predicate: (Short) -> Boolean): Short

/** Use `ShortArray.singleOrNull()` to obtain `Short?`.
 * @see kotlin.collections.singleOrNull */
fun ShortArray.singleOrNull(): Short?

/** Use `ShortArray.singleOrNull(predicate: (Short) -> Boolean)` to obtain `Short?`.
 * @see kotlin.collections.singleOrNull */
fun ShortArray.singleOrNull(predicate: (Short) -> Boolean): Short?

/** Use `ShortArray.slice(indices: IntRange)` to obtain `List<Short>`.
 * @see kotlin.collections.slice */
fun ShortArray.slice(indices: IntRange): List<Short>

/** Use `ShortArray.slice(indices: Iterable<Int>)` to obtain `List<Short>`.
 * @see kotlin.collections.slice */
fun ShortArray.slice(indices: Iterable<Int>): List<Short>

/** Use `ShortArray.sliceArray(indices: Collection<Int>)` to obtain `ShortArray`.
 * @see kotlin.collections.sliceArray */
fun ShortArray.sliceArray(indices: Collection<Int>): ShortArray

/** Use `ShortArray.sliceArray(indices: IntRange)` to obtain `ShortArray`.
 * @see kotlin.collections.sliceArray */
fun ShortArray.sliceArray(indices: IntRange): ShortArray

/** Use `ShortArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun ShortArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `ShortArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun ShortArray.sort(): Unit

/** Use `ShortArray.sort(noinline comparison: (a: Short, b: Short) -> Int)` for its side effects.
 * @see kotlin.collections.sort */
fun ShortArray.sort(noinline comparison: (a: Short, b: Short) -> Int): Unit

/** Use `ShortArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun ShortArray.sortDescending(): Unit

/** Use `ShortArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun ShortArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `ShortArray.sorted()` to obtain `List<Short>`.
 * @see kotlin.collections.sorted */
fun ShortArray.sorted(): List<Short>

/** Use `ShortArray.sortedArray()` to obtain `ShortArray`.
 * @see kotlin.collections.sortedArray */
fun ShortArray.sortedArray(): ShortArray

/** Use `ShortArray.sortedArrayDescending()` to obtain `ShortArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun ShortArray.sortedArrayDescending(): ShortArray

/** Use `ShortArray.sortedBy(crossinline selector: (Short) -> R?)` to obtain `List<Short>`.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> ShortArray.sortedBy(crossinline selector: (Short) -> R?): List<Short>

/** Use `ShortArray.sortedByDescending(crossinline selector: (Short) -> R?)` to obtain `List<Short>`.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> ShortArray.sortedByDescending(crossinline selector: (Short) -> R?): List<Short>

/** Use `ShortArray.sortedDescending()` to obtain `List<Short>`.
 * @see kotlin.collections.sortedDescending */
fun ShortArray.sortedDescending(): List<Short>

/** Use `ShortArray.sortedWith(comparator: Comparator<in Short>)` to obtain `List<Short>`.
 * @see kotlin.collections.sortedWith */
fun ShortArray.sortedWith(comparator: Comparator<in Short>): List<Short>

/** Use `ShortArray.subtract(other: Iterable<Short>)` to obtain `Set<Short>`.
 * @see kotlin.collections.subtract */
fun ShortArray.subtract(other: Iterable<Short>): Set<Short>

/** Use `ShortArray.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun ShortArray.sum(): Int

/** Use `ShortArray.sumBy(selector: (Short) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun ShortArray.sumBy(selector: (Short) -> Int): Int

/** Use `ShortArray.sumByDouble(selector: (Short) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun ShortArray.sumByDouble(selector: (Short) -> Double): Double

/** Use `ShortArray.sumOf(selector: (Short) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun ShortArray.sumOf(selector: (Short) -> Double): Double

/** Use `ShortArray.sumOf(selector: (Short) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun ShortArray.sumOf(selector: (Short) -> Int): Int

/** Use `ShortArray.sumOf(selector: (Short) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun ShortArray.sumOf(selector: (Short) -> Long): Long

/** Use `ShortArray.sumOf(selector: (Short) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun ShortArray.sumOf(selector: (Short) -> UInt): UInt

/** Use `ShortArray.sumOf(selector: (Short) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun ShortArray.sumOf(selector: (Short) -> ULong): ULong

/** Use `ShortArray.sumOf(selector: (Short) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun ShortArray.sumOf(selector: (Short) -> BigDecimal): BigDecimal

/** Use `ShortArray.sumOf(selector: (Short) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun ShortArray.sumOf(selector: (Short) -> BigInteger): BigInteger

/** Use `ShortArray.take(n: Int)` to obtain `List<Short>`.
 * @see kotlin.collections.take */
fun ShortArray.take(n: Int): List<Short>

/** Use `ShortArray.takeLast(n: Int)` to obtain `List<Short>`.
 * @see kotlin.collections.takeLast */
fun ShortArray.takeLast(n: Int): List<Short>

/** Use `ShortArray.takeLastWhile(predicate: (Short) -> Boolean)` to obtain `List<Short>`.
 * @see kotlin.collections.takeLastWhile */
fun ShortArray.takeLastWhile(predicate: (Short) -> Boolean): List<Short>

/** Use `ShortArray.takeWhile(predicate: (Short) -> Boolean)` to obtain `List<Short>`.
 * @see kotlin.collections.takeWhile */
fun ShortArray.takeWhile(predicate: (Short) -> Boolean): List<Short>

/** Use `ShortArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Short>> ShortArray.toCollection(destination: C): C

/** Use `ShortArray.toHashSet()` to obtain `HashSet<Short>`.
 * @see kotlin.collections.toHashSet */
fun ShortArray.toHashSet(): HashSet<Short>

/** Use `ShortArray.toList()` to obtain `List<Short>`.
 * @see kotlin.collections.toList */
fun ShortArray.toList(): List<Short>

/** Use `ShortArray.toMutableList()` to obtain `MutableList<Short>`.
 * @see kotlin.collections.toMutableList */
fun ShortArray.toMutableList(): MutableList<Short>

/** Use `ShortArray.toMutableSet()` to obtain `MutableSet<Short>`.
 * @see kotlin.collections.toMutableSet */
fun ShortArray.toMutableSet(): MutableSet<Short>

/** Use `ShortArray.toSet()` to obtain `Set<Short>`.
 * @see kotlin.collections.toSet */
fun ShortArray.toSet(): Set<Short>

/** Use `ShortArray.toSortedSet()` to obtain `SortedSet<Short>`.
 * @see kotlin.collections.toSortedSet */
fun ShortArray.toSortedSet(): SortedSet<Short>

/** Use `ShortArray.toTypedArray()` to obtain `Array<Short>`.
 * @see kotlin.collections.toTypedArray */
fun ShortArray.toTypedArray(): Array<Short>

/** Returns an array of type UShortArray, which is a copy of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toUShortArray */
fun ShortArray.toUShortArray(): UShortArray

/** Use `ShortArray.union(other: Iterable<Short>)` to obtain `Set<Short>`.
 * @see kotlin.collections.union */
fun ShortArray.union(other: Iterable<Short>): Set<Short>

/** Use `ShortArray.withIndex()` to obtain `Iterable<IndexedValue<Short>>`.
 * @see kotlin.collections.withIndex */
fun ShortArray.withIndex(): Iterable<IndexedValue<Short>>

/** Use `ShortArray.zip(other: Array<out R>)` to obtain `List<Pair<Short, R>>`.
 * @see kotlin.collections.zip */
fun <R> ShortArray.zip(other: Array<out R>): List<Pair<Short, R>>

/** Use `ShortArray.zip(other: ShortArray)` to obtain `List<Pair<Short, Short>>`.
 * @see kotlin.collections.zip */
fun ShortArray.zip(other: ShortArray): List<Pair<Short, Short>>

/** Use `ShortArray.zip(other: Array<out R>, transform: (a: Short, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> ShortArray.zip(other: Array<out R>, transform: (a: Short, b: R) -> V): List<V>

/** Use `ShortArray.zip(other: Iterable<R>)` to obtain `List<Pair<Short, R>>`.
 * @see kotlin.collections.zip */
fun <R> ShortArray.zip(other: Iterable<R>): List<Pair<Short, R>>

/** Use `ShortArray.zip(other: Iterable<R>, transform: (a: Short, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> ShortArray.zip(other: Iterable<R>, transform: (a: Short, b: R) -> V): List<V>

/** Use `ShortArray.zip(other: ShortArray, transform: (a: Short, b: Short) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> ShortArray.zip(other: ShortArray, transform: (a: Short, b: Short) -> V): List<V>
