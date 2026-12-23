package kotlin.collections

/** Use `DoubleArray.all(predicate: (Double) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun DoubleArray.all(predicate: (Double) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun DoubleArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> DoubleArray.allDistinctBy(selector: (Double) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun DoubleArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> DoubleArray.allEqualBy(selector: (Double) -> K): Boolean

/** Use `DoubleArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun DoubleArray.any(): Boolean

/** Use `DoubleArray.any(predicate: (Double) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun DoubleArray.any(predicate: (Double) -> Boolean): Boolean

/** Use `DoubleArray.asIterable()` to obtain `Iterable<Double>`.
 * @see kotlin.collections.asIterable */
fun DoubleArray.asIterable(): Iterable<Double>

/** Use `DoubleArray.asList()` to obtain `List<Double>`.
 * @see kotlin.collections.asList */
fun DoubleArray.asList(): List<Double>

/** Use `DoubleArray.asSequence()` to obtain `Sequence<Double>`.
 * @see kotlin.collections.asSequence */
fun DoubleArray.asSequence(): Sequence<Double>

/** Use `DoubleArray.associate(transform: (Double) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <K, V> DoubleArray.associate(transform: (Double) -> Pair<K, V>): Map<K, V>

/** Use `DoubleArray.associateBy(keySelector: (Double) -> K)` to obtain `Map<K, Double>`.
 * @see kotlin.collections.associateBy */
fun <K> DoubleArray.associateBy(keySelector: (Double) -> K): Map<K, Double>

/** Use `DoubleArray.associateBy(keySelector: (Double) -> K, valueTransform: (Double) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <K, V> DoubleArray.associateBy(keySelector: (Double) -> K, valueTransform: (Double) -> V): Map<K, V>

/** Use `DoubleArray.associateByTo(destination: M, keySelector: (Double) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Double>> DoubleArray.associateByTo(destination: M, keySelector: (Double) -> K): M

/** Use `DoubleArray.associateByTo(destination: M, keySelector: (Double) -> K, valueTransform: (Double) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> DoubleArray.associateByTo(destination: M, keySelector: (Double) -> K, valueTransform: (Double) -> V): M

/** Use `DoubleArray.associateTo(destination: M, transform: (Double) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> DoubleArray.associateTo(destination: M, transform: (Double) -> Pair<K, V>): M

/** Use `DoubleArray.associateWith(valueSelector: (Double) -> V)` to obtain `Map<Double, V>`.
 * @see kotlin.collections.associateWith */
fun <V> DoubleArray.associateWith(valueSelector: (Double) -> V): Map<Double, V>

/** Use `DoubleArray.associateWithTo(destination: M, valueSelector: (Double) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Double, in V>> DoubleArray.associateWithTo(destination: M, valueSelector: (Double) -> V): M

/** Returns an average value of elements in the array.
 * @see kotlin.collections.average */
fun DoubleArray.average(): Double

/** Use `DoubleArray.binarySearch(element: Double, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun DoubleArray.binarySearch(element: Double, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `DoubleArray.component1()` to obtain `Double`.
 * @see kotlin.collections.component1 */
fun DoubleArray.component1(): Double

/** Use `DoubleArray.component2()` to obtain `Double`.
 * @see kotlin.collections.component2 */
fun DoubleArray.component2(): Double

/** Use `DoubleArray.component3()` to obtain `Double`.
 * @see kotlin.collections.component3 */
fun DoubleArray.component3(): Double

/** Use `DoubleArray.component4()` to obtain `Double`.
 * @see kotlin.collections.component4 */
fun DoubleArray.component4(): Double

/** Use `DoubleArray.component5()` to obtain `Double`.
 * @see kotlin.collections.component5 */
fun DoubleArray.component5(): Double

/** Warning since 1.4
 * @see kotlin.collections.contains */
fun DoubleArray.contains(element: Double): Boolean

/** Checks if the two specified arrays are structurally equal to one another.
 * @see kotlin.collections.contentEquals */
fun DoubleArray?.contentEquals(other: DoubleArray?): Boolean

/** Use `DoubleArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun DoubleArray?.contentHashCode(): Int

/** Use `DoubleArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun DoubleArray?.contentToString(): String

/** Use `DoubleArray.copyInto(destination: DoubleArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `DoubleArray`.
 * @see kotlin.collections.copyInto */
fun DoubleArray.copyInto(destination: DoubleArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): DoubleArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun DoubleArray.copyOf(newSize: Int, init: (Int) -> Double): DoubleArray

/** Use `DoubleArray.copyOf()` to obtain `DoubleArray`.
 * @see kotlin.collections.copyOf */
fun DoubleArray.copyOf(): DoubleArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with zero values if necessary.
 * @see kotlin.collections.copyOf */
fun DoubleArray.copyOf(newSize: Int): DoubleArray

/** Use `DoubleArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `DoubleArray`.
 * @see kotlin.collections.copyOfRange */
fun DoubleArray.copyOfRange(fromIndex: Int, toIndex: Int): DoubleArray

/** Use `DoubleArray.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun DoubleArray.count(): Int

/** Use `DoubleArray.count(predicate: (Double) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun DoubleArray.count(predicate: (Double) -> Boolean): Int

/** Use `DoubleArray.distinct()` to obtain `List<Double>`.
 * @see kotlin.collections.distinct */
fun DoubleArray.distinct(): List<Double>

/** Use `DoubleArray.distinctBy(selector: (Double) -> K)` to obtain `List<Double>`.
 * @see kotlin.collections.distinctBy */
fun <K> DoubleArray.distinctBy(selector: (Double) -> K): List<Double>

/** Use `DoubleArray.drop(n: Int)` to obtain `List<Double>`.
 * @see kotlin.collections.drop */
fun DoubleArray.drop(n: Int): List<Double>

/** Use `DoubleArray.dropLast(n: Int)` to obtain `List<Double>`.
 * @see kotlin.collections.dropLast */
fun DoubleArray.dropLast(n: Int): List<Double>

/** Use `DoubleArray.dropLastWhile(predicate: (Double) -> Boolean)` to obtain `List<Double>`.
 * @see kotlin.collections.dropLastWhile */
fun DoubleArray.dropLastWhile(predicate: (Double) -> Boolean): List<Double>

/** Use `DoubleArray.dropWhile(predicate: (Double) -> Boolean)` to obtain `List<Double>`.
 * @see kotlin.collections.dropWhile */
fun DoubleArray.dropWhile(predicate: (Double) -> Boolean): List<Double>

/** Use `DoubleArray.elementAt(index: Int)` to obtain `Double`.
 * @see kotlin.collections.elementAt */
fun DoubleArray.elementAt(index: Int): Double

/** Use `DoubleArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Double)` to obtain `Double`.
 * @see kotlin.collections.elementAtOrElse */
fun DoubleArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Double): Double

/** Use `DoubleArray.elementAtOrNull(index: Int)` to obtain `Double?`.
 * @see kotlin.collections.elementAtOrNull */
fun DoubleArray.elementAtOrNull(index: Int): Double?

/** Use `DoubleArray.fill(element: Double, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun DoubleArray.fill(element: Double, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `DoubleArray.filter(predicate: (Double) -> Boolean)` to obtain `List<Double>`.
 * @see kotlin.collections.filter */
fun DoubleArray.filter(predicate: (Double) -> Boolean): List<Double>

/** Use `DoubleArray.filterIndexed(predicate: (index: Int, Double) -> Boolean)` to obtain `List<Double>`.
 * @see kotlin.collections.filterIndexed */
fun DoubleArray.filterIndexed(predicate: (index: Int, Double) -> Boolean): List<Double>

/** Use `DoubleArray.filterIndexedTo(destination: C, predicate: (index: Int, Double) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Double>> DoubleArray.filterIndexedTo(destination: C, predicate: (index: Int, Double) -> Boolean): C

/** Use `DoubleArray.filterNot(predicate: (Double) -> Boolean)` to obtain `List<Double>`.
 * @see kotlin.collections.filterNot */
fun DoubleArray.filterNot(predicate: (Double) -> Boolean): List<Double>

/** Use `DoubleArray.filterNotTo(destination: C, predicate: (Double) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Double>> DoubleArray.filterNotTo(destination: C, predicate: (Double) -> Boolean): C

/** Use `DoubleArray.filterTo(destination: C, predicate: (Double) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Double>> DoubleArray.filterTo(destination: C, predicate: (Double) -> Boolean): C

/** Use `DoubleArray.find(predicate: (Double) -> Boolean)` to obtain `Double?`.
 * @see kotlin.collections.find */
fun DoubleArray.find(predicate: (Double) -> Boolean): Double?

/** Use `DoubleArray.findLast(predicate: (Double) -> Boolean)` to obtain `Double?`.
 * @see kotlin.collections.findLast */
fun DoubleArray.findLast(predicate: (Double) -> Boolean): Double?

/** Use `DoubleArray.first()` to obtain `Double`.
 * @see kotlin.collections.first */
fun DoubleArray.first(): Double

/** Use `DoubleArray.first(predicate: (Double) -> Boolean)` to obtain `Double`.
 * @see kotlin.collections.first */
fun DoubleArray.first(predicate: (Double) -> Boolean): Double

/** Use `DoubleArray.firstOrNull()` to obtain `Double?`.
 * @see kotlin.collections.firstOrNull */
fun DoubleArray.firstOrNull(): Double?

/** Use `DoubleArray.firstOrNull(predicate: (Double) -> Boolean)` to obtain `Double?`.
 * @see kotlin.collections.firstOrNull */
fun DoubleArray.firstOrNull(predicate: (Double) -> Boolean): Double?

/** Use `DoubleArray.flatMap(transform: (Double) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> DoubleArray.flatMap(transform: (Double) -> Iterable<R>): List<R>

/** Use `DoubleArray.flatMapIndexed(transform: (index: Int, Double) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> DoubleArray.flatMapIndexed(transform: (index: Int, Double) -> Iterable<R>): List<R>

/** Use `DoubleArray.flatMapIndexedTo(destination: C, transform: (index: Int, Double) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> DoubleArray.flatMapIndexedTo(destination: C, transform: (index: Int, Double) -> Iterable<R>): C

/** Use `DoubleArray.flatMapTo(destination: C, transform: (Double) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> DoubleArray.flatMapTo(destination: C, transform: (Double) -> Iterable<R>): C

/** Use `DoubleArray.fold(initial: R, operation: (acc: R, Double) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> DoubleArray.fold(initial: R, operation: (acc: R, Double) -> R): R

/** Use `DoubleArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Double) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> DoubleArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Double) -> R): R

/** Use `DoubleArray.foldRight(initial: R, operation: (Double, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> DoubleArray.foldRight(initial: R, operation: (Double, acc: R) -> R): R

/** Use `DoubleArray.foldRightIndexed(initial: R, operation: (index: Int, Double, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> DoubleArray.foldRightIndexed(initial: R, operation: (index: Int, Double, acc: R) -> R): R

/** Use `DoubleArray.forEach(action: (Double) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun DoubleArray.forEach(action: (Double) -> Unit): Unit

/** Use `DoubleArray.forEachIndexed(action: (index: Int, Double) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun DoubleArray.forEachIndexed(action: (index: Int, Double) -> Unit): Unit

/** Use `DoubleArray.getOrElse(index: Int, defaultValue: (Int) -> Double)` to obtain `Double`.
 * @see kotlin.collections.getOrElse */
fun DoubleArray.getOrElse(index: Int, defaultValue: (Int) -> Double): Double

/** Use `DoubleArray.getOrNull(index: Int)` to obtain `Double?`.
 * @see kotlin.collections.getOrNull */
fun DoubleArray.getOrNull(index: Int): Double?

/** Use `DoubleArray.groupBy(keySelector: (Double) -> K)` to obtain `Map<K, List<Double>>`.
 * @see kotlin.collections.groupBy */
fun <K> DoubleArray.groupBy(keySelector: (Double) -> K): Map<K, List<Double>>

/** Use `DoubleArray.groupBy(keySelector: (Double) -> K, valueTransform: (Double) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> DoubleArray.groupBy(keySelector: (Double) -> K, valueTransform: (Double) -> V): Map<K, List<V>>

/** Use `DoubleArray.groupByTo(destination: M, keySelector: (Double) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Double>>> DoubleArray.groupByTo(destination: M, keySelector: (Double) -> K): M

/** Use `DoubleArray.groupByTo(destination: M, keySelector: (Double) -> K, valueTransform: (Double) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> DoubleArray.groupByTo(destination: M, keySelector: (Double) -> K, valueTransform: (Double) -> V): M

/** Warning since 1.4
 * @see kotlin.collections.indexOf */
fun DoubleArray.indexOf(element: Double): Int

/** Use `DoubleArray.indexOfFirst(predicate: (Double) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun DoubleArray.indexOfFirst(predicate: (Double) -> Boolean): Int

/** Use `DoubleArray.indexOfLast(predicate: (Double) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun DoubleArray.indexOfLast(predicate: (Double) -> Boolean): Int

/** Use `DoubleArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val DoubleArray.indices: IntRange

/** Use `DoubleArray.intersect(other: Iterable<Double>)` to obtain `Set<Double>`.
 * @see kotlin.collections.intersect */
fun DoubleArray.intersect(other: Iterable<Double>): Set<Double>

/** Use `DoubleArray.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun DoubleArray.isEmpty(): Boolean

/** Use `DoubleArray.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun DoubleArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun DoubleArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> DoubleArray.isSortedBy(selector: (Double) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> DoubleArray.isSortedByDescending(selector: (Double) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun DoubleArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun DoubleArray.isSortedWith(comparator: Comparator<in Double>): Boolean

/** Use `DoubleArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Double) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> DoubleArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Double) -> CharSequence? = null): A

/** Use `DoubleArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Double) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun DoubleArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Double) -> CharSequence? = null): String

/** Use `DoubleArray.last()` to obtain `Double`.
 * @see kotlin.collections.last */
fun DoubleArray.last(): Double

/** Use `DoubleArray.last(predicate: (Double) -> Boolean)` to obtain `Double`.
 * @see kotlin.collections.last */
fun DoubleArray.last(predicate: (Double) -> Boolean): Double

/** Use `DoubleArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val DoubleArray.lastIndex: Int

/** Warning since 1.4
 * @see kotlin.collections.lastIndexOf */
fun DoubleArray.lastIndexOf(element: Double): Int

/** Use `DoubleArray.lastOrNull()` to obtain `Double?`.
 * @see kotlin.collections.lastOrNull */
fun DoubleArray.lastOrNull(): Double?

/** Use `DoubleArray.lastOrNull(predicate: (Double) -> Boolean)` to obtain `Double?`.
 * @see kotlin.collections.lastOrNull */
fun DoubleArray.lastOrNull(predicate: (Double) -> Boolean): Double?

/** Use `DoubleArray.map(transform: (Double) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> DoubleArray.map(transform: (Double) -> R): List<R>

/** Use `DoubleArray.mapIndexed(transform: (index: Int, Double) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> DoubleArray.mapIndexed(transform: (index: Int, Double) -> R): List<R>

/** Use `DoubleArray.mapIndexedTo(destination: C, transform: (index: Int, Double) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> DoubleArray.mapIndexedTo(destination: C, transform: (index: Int, Double) -> R): C

/** Use `DoubleArray.mapTo(destination: C, transform: (Double) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> DoubleArray.mapTo(destination: C, transform: (Double) -> R): C

/** Returns the largest element.
 * @see kotlin.collections.max */
fun DoubleArray.max(): Double

/** Use `DoubleArray.max()` to obtain `Double?`.
 * @see kotlin.collections.max */
fun DoubleArray.max(): Double?

/** Use `DoubleArray.maxBy(selector: (Double) -> R)` to obtain `Double`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> DoubleArray.maxBy(selector: (Double) -> R): Double

/** Use `DoubleArray.maxBy(selector: (Double) -> R)` to obtain `Double?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> DoubleArray.maxBy(selector: (Double) -> R): Double?

/** Use `DoubleArray.maxByOrNull(selector: (Double) -> R)` to obtain `Double?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> DoubleArray.maxByOrNull(selector: (Double) -> R): Double?

/** Use `DoubleArray.maxOf(selector: (Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun DoubleArray.maxOf(selector: (Double) -> Double): Double

/** Use `DoubleArray.maxOf(selector: (Double) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun DoubleArray.maxOf(selector: (Double) -> Float): Float

/** Use `DoubleArray.maxOf(selector: (Double) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> DoubleArray.maxOf(selector: (Double) -> R): R

/** Use `DoubleArray.maxOfOrNull(selector: (Double) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun DoubleArray.maxOfOrNull(selector: (Double) -> Double): Double?

/** Use `DoubleArray.maxOfOrNull(selector: (Double) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun DoubleArray.maxOfOrNull(selector: (Double) -> Float): Float?

/** Use `DoubleArray.maxOfOrNull(selector: (Double) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> DoubleArray.maxOfOrNull(selector: (Double) -> R): R?

/** Use `DoubleArray.maxOfWith(comparator: Comparator<in R>, selector: (Double) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> DoubleArray.maxOfWith(comparator: Comparator<in R>, selector: (Double) -> R): R

/** Use `DoubleArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Double) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> DoubleArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Double) -> R): R?

/** Returns the largest element or null if the array is empty.
 * @see kotlin.collections.maxOrNull */
fun DoubleArray.maxOrNull(): Double?

/** Use `DoubleArray.maxWith(comparator: Comparator<in Double>)` to obtain `Double`.
 * @see kotlin.collections.maxWith */
fun DoubleArray.maxWith(comparator: Comparator<in Double>): Double

/** Use `DoubleArray.maxWith(comparator: Comparator<in Double>)` to obtain `Double?`.
 * @see kotlin.collections.maxWith */
fun DoubleArray.maxWith(comparator: Comparator<in Double>): Double?

/** Use `DoubleArray.maxWithOrNull(comparator: Comparator<in Double>)` to obtain `Double?`.
 * @see kotlin.collections.maxWithOrNull */
fun DoubleArray.maxWithOrNull(comparator: Comparator<in Double>): Double?

/** Returns the smallest element.
 * @see kotlin.collections.min */
fun DoubleArray.min(): Double

/** Use `DoubleArray.min()` to obtain `Double?`.
 * @see kotlin.collections.min */
fun DoubleArray.min(): Double?

/** Use `DoubleArray.minBy(selector: (Double) -> R)` to obtain `Double`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> DoubleArray.minBy(selector: (Double) -> R): Double

/** Use `DoubleArray.minBy(selector: (Double) -> R)` to obtain `Double?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> DoubleArray.minBy(selector: (Double) -> R): Double?

/** Use `DoubleArray.minByOrNull(selector: (Double) -> R)` to obtain `Double?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> DoubleArray.minByOrNull(selector: (Double) -> R): Double?

/** Use `DoubleArray.minOf(selector: (Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun DoubleArray.minOf(selector: (Double) -> Double): Double

/** Use `DoubleArray.minOf(selector: (Double) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun DoubleArray.minOf(selector: (Double) -> Float): Float

/** Use `DoubleArray.minOf(selector: (Double) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> DoubleArray.minOf(selector: (Double) -> R): R

/** Use `DoubleArray.minOfOrNull(selector: (Double) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun DoubleArray.minOfOrNull(selector: (Double) -> Double): Double?

/** Use `DoubleArray.minOfOrNull(selector: (Double) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun DoubleArray.minOfOrNull(selector: (Double) -> Float): Float?

/** Use `DoubleArray.minOfOrNull(selector: (Double) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> DoubleArray.minOfOrNull(selector: (Double) -> R): R?

/** Use `DoubleArray.minOfWith(comparator: Comparator<in R>, selector: (Double) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> DoubleArray.minOfWith(comparator: Comparator<in R>, selector: (Double) -> R): R

/** Use `DoubleArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Double) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> DoubleArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Double) -> R): R?

/** Returns the smallest element or null if the array is empty.
 * @see kotlin.collections.minOrNull */
fun DoubleArray.minOrNull(): Double?

/** Use `DoubleArray.minWith(comparator: Comparator<in Double>)` to obtain `Double`.
 * @see kotlin.collections.minWith */
fun DoubleArray.minWith(comparator: Comparator<in Double>): Double

/** Use `DoubleArray.minWith(comparator: Comparator<in Double>)` to obtain `Double?`.
 * @see kotlin.collections.minWith */
fun DoubleArray.minWith(comparator: Comparator<in Double>): Double?

/** Use `DoubleArray.minWithOrNull(comparator: Comparator<in Double>)` to obtain `Double?`.
 * @see kotlin.collections.minWithOrNull */
fun DoubleArray.minWithOrNull(comparator: Comparator<in Double>): Double?

/** Use `DoubleArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun DoubleArray.none(): Boolean

/** Use `DoubleArray.none(predicate: (Double) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun DoubleArray.none(predicate: (Double) -> Boolean): Boolean

/** Use `DoubleArray.onEach(action: (Double) -> Unit)` to obtain `DoubleArray`.
 * @see kotlin.collections.onEach */
fun DoubleArray.onEach(action: (Double) -> Unit): DoubleArray

/** Use `DoubleArray.onEachIndexed(action: (index: Int, Double) -> Unit)` to obtain `DoubleArray`.
 * @see kotlin.collections.onEachIndexed */
fun DoubleArray.onEachIndexed(action: (index: Int, Double) -> Unit): DoubleArray

/** Use `DoubleArray.partition(predicate: (Double) -> Boolean)` to obtain `Pair<List<Double>, List<Double>>`.
 * @see kotlin.collections.partition */
fun DoubleArray.partition(predicate: (Double) -> Boolean): Pair<List<Double>, List<Double>>

/** Use `DoubleArray.plus(element: Double)` to obtain `DoubleArray`.
 * @see kotlin.collections.plus */
fun DoubleArray.plus(element: Double): DoubleArray

/** Use `DoubleArray.plus(elements: Collection<Double>)` to obtain `DoubleArray`.
 * @see kotlin.collections.plus */
fun DoubleArray.plus(elements: Collection<Double>): DoubleArray

/** Use `DoubleArray.plus(elements: DoubleArray)` to obtain `DoubleArray`.
 * @see kotlin.collections.plus */
fun DoubleArray.plus(elements: DoubleArray): DoubleArray

/** Use `DoubleArray.random()` to obtain `Double`.
 * @see kotlin.collections.random */
fun DoubleArray.random(): Double

/** Use `DoubleArray.random(random: Random)` to obtain `Double`.
 * @see kotlin.collections.random */
fun DoubleArray.random(random: Random): Double

/** Use `DoubleArray.randomOrNull()` to obtain `Double?`.
 * @see kotlin.collections.randomOrNull */
fun DoubleArray.randomOrNull(): Double?

/** Use `DoubleArray.randomOrNull(random: Random)` to obtain `Double?`.
 * @see kotlin.collections.randomOrNull */
fun DoubleArray.randomOrNull(random: Random): Double?

/** Use `DoubleArray.reduce(operation: (acc: Double, Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.reduce */
fun DoubleArray.reduce(operation: (acc: Double, Double) -> Double): Double

/** Use `DoubleArray.reduceIndexed(operation: (index: Int, acc: Double, Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.reduceIndexed */
fun DoubleArray.reduceIndexed(operation: (index: Int, acc: Double, Double) -> Double): Double

/** Use `DoubleArray.reduceIndexedOrNull(operation: (index: Int, acc: Double, Double) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun DoubleArray.reduceIndexedOrNull(operation: (index: Int, acc: Double, Double) -> Double): Double?

/** Use `DoubleArray.reduceOrNull(operation: (acc: Double, Double) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.reduceOrNull */
fun DoubleArray.reduceOrNull(operation: (acc: Double, Double) -> Double): Double?

/** Use `DoubleArray.reduceRight(operation: (Double, acc: Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.reduceRight */
fun DoubleArray.reduceRight(operation: (Double, acc: Double) -> Double): Double

/** Use `DoubleArray.reduceRightIndexed(operation: (index: Int, Double, acc: Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.reduceRightIndexed */
fun DoubleArray.reduceRightIndexed(operation: (index: Int, Double, acc: Double) -> Double): Double

/** Use `DoubleArray.reduceRightIndexedOrNull(operation: (index: Int, Double, acc: Double) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun DoubleArray.reduceRightIndexedOrNull(operation: (index: Int, Double, acc: Double) -> Double): Double?

/** Use `DoubleArray.reduceRightOrNull(operation: (Double, acc: Double) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.reduceRightOrNull */
fun DoubleArray.reduceRightOrNull(operation: (Double, acc: Double) -> Double): Double?

/** Use `DoubleArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun DoubleArray.reverse(): Unit

/** Use `DoubleArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun DoubleArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `DoubleArray.reversed()` to obtain `List<Double>`.
 * @see kotlin.collections.reversed */
fun DoubleArray.reversed(): List<Double>

/** Use `DoubleArray.reversedArray()` to obtain `DoubleArray`.
 * @see kotlin.collections.reversedArray */
fun DoubleArray.reversedArray(): DoubleArray

/** Use `DoubleArray.runningFold(initial: R, operation: (acc: R, Double) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> DoubleArray.runningFold(initial: R, operation: (acc: R, Double) -> R): List<R>

/** Use `DoubleArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Double) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> DoubleArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Double) -> R): List<R>

/** Use `DoubleArray.runningReduce(operation: (acc: Double, Double) -> Double)` to obtain `List<Double>`.
 * @see kotlin.collections.runningReduce */
fun DoubleArray.runningReduce(operation: (acc: Double, Double) -> Double): List<Double>

/** Use `DoubleArray.runningReduceIndexed(operation: (index: Int, acc: Double, Double) -> Double)` to obtain `List<Double>`.
 * @see kotlin.collections.runningReduceIndexed */
fun DoubleArray.runningReduceIndexed(operation: (index: Int, acc: Double, Double) -> Double): List<Double>

/** Use `DoubleArray.scan(initial: R, operation: (acc: R, Double) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> DoubleArray.scan(initial: R, operation: (acc: R, Double) -> R): List<R>

/** Use `DoubleArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Double) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> DoubleArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Double) -> R): List<R>

/** Use `DoubleArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun DoubleArray.shuffle(): Unit

/** Use `DoubleArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun DoubleArray.shuffle(random: Random): Unit

/** Use `DoubleArray.single()` to obtain `Double`.
 * @see kotlin.collections.single */
fun DoubleArray.single(): Double

/** Use `DoubleArray.single(predicate: (Double) -> Boolean)` to obtain `Double`.
 * @see kotlin.collections.single */
fun DoubleArray.single(predicate: (Double) -> Boolean): Double

/** Use `DoubleArray.singleOrNull()` to obtain `Double?`.
 * @see kotlin.collections.singleOrNull */
fun DoubleArray.singleOrNull(): Double?

/** Use `DoubleArray.singleOrNull(predicate: (Double) -> Boolean)` to obtain `Double?`.
 * @see kotlin.collections.singleOrNull */
fun DoubleArray.singleOrNull(predicate: (Double) -> Boolean): Double?

/** Use `DoubleArray.slice(indices: IntRange)` to obtain `List<Double>`.
 * @see kotlin.collections.slice */
fun DoubleArray.slice(indices: IntRange): List<Double>

/** Use `DoubleArray.slice(indices: Iterable<Int>)` to obtain `List<Double>`.
 * @see kotlin.collections.slice */
fun DoubleArray.slice(indices: Iterable<Int>): List<Double>

/** Use `DoubleArray.sliceArray(indices: Collection<Int>)` to obtain `DoubleArray`.
 * @see kotlin.collections.sliceArray */
fun DoubleArray.sliceArray(indices: Collection<Int>): DoubleArray

/** Use `DoubleArray.sliceArray(indices: IntRange)` to obtain `DoubleArray`.
 * @see kotlin.collections.sliceArray */
fun DoubleArray.sliceArray(indices: IntRange): DoubleArray

/** Use `DoubleArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun DoubleArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `DoubleArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun DoubleArray.sort(): Unit

/** Use `DoubleArray.sort(noinline comparison: (a: Double, b: Double) -> Int)` for its side effects.
 * @see kotlin.collections.sort */
fun DoubleArray.sort(noinline comparison: (a: Double, b: Double) -> Int): Unit

/** Use `DoubleArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun DoubleArray.sortDescending(): Unit

/** Use `DoubleArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun DoubleArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `DoubleArray.sorted()` to obtain `List<Double>`.
 * @see kotlin.collections.sorted */
fun DoubleArray.sorted(): List<Double>

/** Use `DoubleArray.sortedArray()` to obtain `DoubleArray`.
 * @see kotlin.collections.sortedArray */
fun DoubleArray.sortedArray(): DoubleArray

/** Use `DoubleArray.sortedArrayDescending()` to obtain `DoubleArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun DoubleArray.sortedArrayDescending(): DoubleArray

/** Use `DoubleArray.sortedBy(crossinline selector: (Double) -> R?)` to obtain `List<Double>`.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> DoubleArray.sortedBy(crossinline selector: (Double) -> R?): List<Double>

/** Use `DoubleArray.sortedByDescending(crossinline selector: (Double) -> R?)` to obtain `List<Double>`.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> DoubleArray.sortedByDescending(crossinline selector: (Double) -> R?): List<Double>

/** Use `DoubleArray.sortedDescending()` to obtain `List<Double>`.
 * @see kotlin.collections.sortedDescending */
fun DoubleArray.sortedDescending(): List<Double>

/** Use `DoubleArray.sortedWith(comparator: Comparator<in Double>)` to obtain `List<Double>`.
 * @see kotlin.collections.sortedWith */
fun DoubleArray.sortedWith(comparator: Comparator<in Double>): List<Double>

/** Use `DoubleArray.subtract(other: Iterable<Double>)` to obtain `Set<Double>`.
 * @see kotlin.collections.subtract */
fun DoubleArray.subtract(other: Iterable<Double>): Set<Double>

/** Returns the sum of all elements in the array.
 * @see kotlin.collections.sum */
fun DoubleArray.sum(): Double

/** Use `DoubleArray.sumBy(selector: (Double) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun DoubleArray.sumBy(selector: (Double) -> Int): Int

/** Use `DoubleArray.sumByDouble(selector: (Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun DoubleArray.sumByDouble(selector: (Double) -> Double): Double

/** Use `DoubleArray.sumOf(selector: (Double) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun DoubleArray.sumOf(selector: (Double) -> Double): Double

/** Use `DoubleArray.sumOf(selector: (Double) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun DoubleArray.sumOf(selector: (Double) -> Int): Int

/** Use `DoubleArray.sumOf(selector: (Double) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun DoubleArray.sumOf(selector: (Double) -> Long): Long

/** Use `DoubleArray.sumOf(selector: (Double) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun DoubleArray.sumOf(selector: (Double) -> UInt): UInt

/** Use `DoubleArray.sumOf(selector: (Double) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun DoubleArray.sumOf(selector: (Double) -> ULong): ULong

/** Use `DoubleArray.sumOf(selector: (Double) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun DoubleArray.sumOf(selector: (Double) -> BigDecimal): BigDecimal

/** Use `DoubleArray.sumOf(selector: (Double) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun DoubleArray.sumOf(selector: (Double) -> BigInteger): BigInteger

/** Use `DoubleArray.take(n: Int)` to obtain `List<Double>`.
 * @see kotlin.collections.take */
fun DoubleArray.take(n: Int): List<Double>

/** Use `DoubleArray.takeLast(n: Int)` to obtain `List<Double>`.
 * @see kotlin.collections.takeLast */
fun DoubleArray.takeLast(n: Int): List<Double>

/** Use `DoubleArray.takeLastWhile(predicate: (Double) -> Boolean)` to obtain `List<Double>`.
 * @see kotlin.collections.takeLastWhile */
fun DoubleArray.takeLastWhile(predicate: (Double) -> Boolean): List<Double>

/** Use `DoubleArray.takeWhile(predicate: (Double) -> Boolean)` to obtain `List<Double>`.
 * @see kotlin.collections.takeWhile */
fun DoubleArray.takeWhile(predicate: (Double) -> Boolean): List<Double>

/** Use `DoubleArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Double>> DoubleArray.toCollection(destination: C): C

/** Use `DoubleArray.toHashSet()` to obtain `HashSet<Double>`.
 * @see kotlin.collections.toHashSet */
fun DoubleArray.toHashSet(): HashSet<Double>

/** Use `DoubleArray.toList()` to obtain `List<Double>`.
 * @see kotlin.collections.toList */
fun DoubleArray.toList(): List<Double>

/** Use `DoubleArray.toMutableList()` to obtain `MutableList<Double>`.
 * @see kotlin.collections.toMutableList */
fun DoubleArray.toMutableList(): MutableList<Double>

/** Use `DoubleArray.toMutableSet()` to obtain `MutableSet<Double>`.
 * @see kotlin.collections.toMutableSet */
fun DoubleArray.toMutableSet(): MutableSet<Double>

/** Use `DoubleArray.toSet()` to obtain `Set<Double>`.
 * @see kotlin.collections.toSet */
fun DoubleArray.toSet(): Set<Double>

/** Use `DoubleArray.toSortedSet()` to obtain `SortedSet<Double>`.
 * @see kotlin.collections.toSortedSet */
fun DoubleArray.toSortedSet(): SortedSet<Double>

/** Use `DoubleArray.toTypedArray()` to obtain `Array<Double>`.
 * @see kotlin.collections.toTypedArray */
fun DoubleArray.toTypedArray(): Array<Double>

/** Use `DoubleArray.union(other: Iterable<Double>)` to obtain `Set<Double>`.
 * @see kotlin.collections.union */
fun DoubleArray.union(other: Iterable<Double>): Set<Double>

/** Use `DoubleArray.withIndex()` to obtain `Iterable<IndexedValue<Double>>`.
 * @see kotlin.collections.withIndex */
fun DoubleArray.withIndex(): Iterable<IndexedValue<Double>>

/** Use `DoubleArray.zip(other: Array<out R>)` to obtain `List<Pair<Double, R>>`.
 * @see kotlin.collections.zip */
fun <R> DoubleArray.zip(other: Array<out R>): List<Pair<Double, R>>

/** Use `DoubleArray.zip(other: DoubleArray)` to obtain `List<Pair<Double, Double>>`.
 * @see kotlin.collections.zip */
fun DoubleArray.zip(other: DoubleArray): List<Pair<Double, Double>>

/** Use `DoubleArray.zip(other: Array<out R>, transform: (a: Double, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> DoubleArray.zip(other: Array<out R>, transform: (a: Double, b: R) -> V): List<V>

/** Use `DoubleArray.zip(other: Iterable<R>)` to obtain `List<Pair<Double, R>>`.
 * @see kotlin.collections.zip */
fun <R> DoubleArray.zip(other: Iterable<R>): List<Pair<Double, R>>

/** Use `DoubleArray.zip(other: Iterable<R>, transform: (a: Double, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> DoubleArray.zip(other: Iterable<R>, transform: (a: Double, b: R) -> V): List<V>

/** Use `DoubleArray.zip(other: DoubleArray, transform: (a: Double, b: Double) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> DoubleArray.zip(other: DoubleArray, transform: (a: Double, b: Double) -> V): List<V>
