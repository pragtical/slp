package kotlin.collections

/** Use `IntArray.all(predicate: (Int) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun IntArray.all(predicate: (Int) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun IntArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> IntArray.allDistinctBy(selector: (Int) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun IntArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> IntArray.allEqualBy(selector: (Int) -> K): Boolean

/** Use `IntArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun IntArray.any(): Boolean

/** Use `IntArray.any(predicate: (Int) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun IntArray.any(predicate: (Int) -> Boolean): Boolean

/** Use `IntArray.asIterable()` to obtain `Iterable<Int>`.
 * @see kotlin.collections.asIterable */
fun IntArray.asIterable(): Iterable<Int>

/** Use `IntArray.asList()` to obtain `List<Int>`.
 * @see kotlin.collections.asList */
fun IntArray.asList(): List<Int>

/** Use `IntArray.asSequence()` to obtain `Sequence<Int>`.
 * @see kotlin.collections.asSequence */
fun IntArray.asSequence(): Sequence<Int>

/** Use `IntArray.associate(transform: (Int) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <K, V> IntArray.associate(transform: (Int) -> Pair<K, V>): Map<K, V>

/** Use `IntArray.associateBy(keySelector: (Int) -> K)` to obtain `Map<K, Int>`.
 * @see kotlin.collections.associateBy */
fun <K> IntArray.associateBy(keySelector: (Int) -> K): Map<K, Int>

/** Use `IntArray.associateBy(keySelector: (Int) -> K, valueTransform: (Int) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <K, V> IntArray.associateBy(keySelector: (Int) -> K, valueTransform: (Int) -> V): Map<K, V>

/** Use `IntArray.associateByTo(destination: M, keySelector: (Int) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Int>> IntArray.associateByTo(destination: M, keySelector: (Int) -> K): M

/** Use `IntArray.associateByTo(destination: M, keySelector: (Int) -> K, valueTransform: (Int) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> IntArray.associateByTo(destination: M, keySelector: (Int) -> K, valueTransform: (Int) -> V): M

/** Use `IntArray.associateTo(destination: M, transform: (Int) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> IntArray.associateTo(destination: M, transform: (Int) -> Pair<K, V>): M

/** Use `IntArray.associateWith(valueSelector: (Int) -> V)` to obtain `Map<Int, V>`.
 * @see kotlin.collections.associateWith */
fun <V> IntArray.associateWith(valueSelector: (Int) -> V): Map<Int, V>

/** Use `IntArray.associateWithTo(destination: M, valueSelector: (Int) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Int, in V>> IntArray.associateWithTo(destination: M, valueSelector: (Int) -> V): M

/** Returns an array of type UIntArray, which is a view of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asUIntArray */
fun IntArray.asUIntArray(): UIntArray

/** Use `IntArray.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun IntArray.average(): Double

/** Use `IntArray.binarySearch(element: Int, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun IntArray.binarySearch(element: Int, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `IntArray.component1()` to obtain `Int`.
 * @see kotlin.collections.component1 */
fun IntArray.component1(): Int

/** Use `IntArray.component2()` to obtain `Int`.
 * @see kotlin.collections.component2 */
fun IntArray.component2(): Int

/** Use `IntArray.component3()` to obtain `Int`.
 * @see kotlin.collections.component3 */
fun IntArray.component3(): Int

/** Use `IntArray.component4()` to obtain `Int`.
 * @see kotlin.collections.component4 */
fun IntArray.component4(): Int

/** Use `IntArray.component5()` to obtain `Int`.
 * @see kotlin.collections.component5 */
fun IntArray.component5(): Int

/** Use `IntArray.contains(element: Int)` to obtain `Boolean`.
 * @see kotlin.collections.contains */
fun IntArray.contains(element: Int): Boolean

/** Use `IntArray?.contentEquals(other: IntArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun IntArray?.contentEquals(other: IntArray?): Boolean

/** Use `IntArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun IntArray?.contentHashCode(): Int

/** Use `IntArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun IntArray?.contentToString(): String

/** Use `IntArray.copyInto(destination: IntArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `IntArray`.
 * @see kotlin.collections.copyInto */
fun IntArray.copyInto(destination: IntArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): IntArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun IntArray.copyOf(newSize: Int, init: (Int) -> Int): IntArray

/** Use `IntArray.copyOf()` to obtain `IntArray`.
 * @see kotlin.collections.copyOf */
fun IntArray.copyOf(): IntArray

/** Use `IntArray.copyOf(newSize: Int)` to obtain `IntArray`.
 * @see kotlin.collections.copyOf */
fun IntArray.copyOf(newSize: Int): IntArray

/** Use `IntArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `IntArray`.
 * @see kotlin.collections.copyOfRange */
fun IntArray.copyOfRange(fromIndex: Int, toIndex: Int): IntArray

/** Use `IntArray.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun IntArray.count(): Int

/** Use `IntArray.count(predicate: (Int) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun IntArray.count(predicate: (Int) -> Boolean): Int

/** Use `IntArray.distinct()` to obtain `List<Int>`.
 * @see kotlin.collections.distinct */
fun IntArray.distinct(): List<Int>

/** Use `IntArray.distinctBy(selector: (Int) -> K)` to obtain `List<Int>`.
 * @see kotlin.collections.distinctBy */
fun <K> IntArray.distinctBy(selector: (Int) -> K): List<Int>

/** Use `IntArray.drop(n: Int)` to obtain `List<Int>`.
 * @see kotlin.collections.drop */
fun IntArray.drop(n: Int): List<Int>

/** Use `IntArray.dropLast(n: Int)` to obtain `List<Int>`.
 * @see kotlin.collections.dropLast */
fun IntArray.dropLast(n: Int): List<Int>

/** Use `IntArray.dropLastWhile(predicate: (Int) -> Boolean)` to obtain `List<Int>`.
 * @see kotlin.collections.dropLastWhile */
fun IntArray.dropLastWhile(predicate: (Int) -> Boolean): List<Int>

/** Use `IntArray.dropWhile(predicate: (Int) -> Boolean)` to obtain `List<Int>`.
 * @see kotlin.collections.dropWhile */
fun IntArray.dropWhile(predicate: (Int) -> Boolean): List<Int>

/** Use `IntArray.elementAt(index: Int)` to obtain `Int`.
 * @see kotlin.collections.elementAt */
fun IntArray.elementAt(index: Int): Int

/** Use `IntArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.elementAtOrElse */
fun IntArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Int): Int

/** Use `IntArray.elementAtOrNull(index: Int)` to obtain `Int?`.
 * @see kotlin.collections.elementAtOrNull */
fun IntArray.elementAtOrNull(index: Int): Int?

/** Use `IntArray.fill(element: Int, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun IntArray.fill(element: Int, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `IntArray.filter(predicate: (Int) -> Boolean)` to obtain `List<Int>`.
 * @see kotlin.collections.filter */
fun IntArray.filter(predicate: (Int) -> Boolean): List<Int>

/** Use `IntArray.filterIndexed(predicate: (index: Int, Int) -> Boolean)` to obtain `List<Int>`.
 * @see kotlin.collections.filterIndexed */
fun IntArray.filterIndexed(predicate: (index: Int, Int) -> Boolean): List<Int>

/** Use `IntArray.filterIndexedTo(destination: C, predicate: (index: Int, Int) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Int>> IntArray.filterIndexedTo(destination: C, predicate: (index: Int, Int) -> Boolean): C

/** Use `IntArray.filterNot(predicate: (Int) -> Boolean)` to obtain `List<Int>`.
 * @see kotlin.collections.filterNot */
fun IntArray.filterNot(predicate: (Int) -> Boolean): List<Int>

/** Use `IntArray.filterNotTo(destination: C, predicate: (Int) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Int>> IntArray.filterNotTo(destination: C, predicate: (Int) -> Boolean): C

/** Use `IntArray.filterTo(destination: C, predicate: (Int) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Int>> IntArray.filterTo(destination: C, predicate: (Int) -> Boolean): C

/** Use `IntArray.find(predicate: (Int) -> Boolean)` to obtain `Int?`.
 * @see kotlin.collections.find */
fun IntArray.find(predicate: (Int) -> Boolean): Int?

/** Use `IntArray.findLast(predicate: (Int) -> Boolean)` to obtain `Int?`.
 * @see kotlin.collections.findLast */
fun IntArray.findLast(predicate: (Int) -> Boolean): Int?

/** Use `IntArray.first()` to obtain `Int`.
 * @see kotlin.collections.first */
fun IntArray.first(): Int

/** Use `IntArray.first(predicate: (Int) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.first */
fun IntArray.first(predicate: (Int) -> Boolean): Int

/** Use `IntArray.firstOrNull()` to obtain `Int?`.
 * @see kotlin.collections.firstOrNull */
fun IntArray.firstOrNull(): Int?

/** Use `IntArray.firstOrNull(predicate: (Int) -> Boolean)` to obtain `Int?`.
 * @see kotlin.collections.firstOrNull */
fun IntArray.firstOrNull(predicate: (Int) -> Boolean): Int?

/** Use `IntArray.flatMap(transform: (Int) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> IntArray.flatMap(transform: (Int) -> Iterable<R>): List<R>

/** Use `IntArray.flatMapIndexed(transform: (index: Int, Int) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> IntArray.flatMapIndexed(transform: (index: Int, Int) -> Iterable<R>): List<R>

/** Use `IntArray.flatMapIndexedTo(destination: C, transform: (index: Int, Int) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> IntArray.flatMapIndexedTo(destination: C, transform: (index: Int, Int) -> Iterable<R>): C

/** Use `IntArray.flatMapTo(destination: C, transform: (Int) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> IntArray.flatMapTo(destination: C, transform: (Int) -> Iterable<R>): C

/** Use `IntArray.fold(initial: R, operation: (acc: R, Int) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> IntArray.fold(initial: R, operation: (acc: R, Int) -> R): R

/** Use `IntArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Int) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> IntArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Int) -> R): R

/** Use `IntArray.foldRight(initial: R, operation: (Int, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> IntArray.foldRight(initial: R, operation: (Int, acc: R) -> R): R

/** Use `IntArray.foldRightIndexed(initial: R, operation: (index: Int, Int, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> IntArray.foldRightIndexed(initial: R, operation: (index: Int, Int, acc: R) -> R): R

/** Use `IntArray.forEach(action: (Int) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun IntArray.forEach(action: (Int) -> Unit): Unit

/** Use `IntArray.forEachIndexed(action: (index: Int, Int) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun IntArray.forEachIndexed(action: (index: Int, Int) -> Unit): Unit

/** Use `IntArray.getOrElse(index: Int, defaultValue: (Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.getOrElse */
fun IntArray.getOrElse(index: Int, defaultValue: (Int) -> Int): Int

/** Use `IntArray.getOrNull(index: Int)` to obtain `Int?`.
 * @see kotlin.collections.getOrNull */
fun IntArray.getOrNull(index: Int): Int?

/** Use `IntArray.groupBy(keySelector: (Int) -> K)` to obtain `Map<K, List<Int>>`.
 * @see kotlin.collections.groupBy */
fun <K> IntArray.groupBy(keySelector: (Int) -> K): Map<K, List<Int>>

/** Use `IntArray.groupBy(keySelector: (Int) -> K, valueTransform: (Int) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> IntArray.groupBy(keySelector: (Int) -> K, valueTransform: (Int) -> V): Map<K, List<V>>

/** Use `IntArray.groupByTo(destination: M, keySelector: (Int) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Int>>> IntArray.groupByTo(destination: M, keySelector: (Int) -> K): M

/** Use `IntArray.groupByTo(destination: M, keySelector: (Int) -> K, valueTransform: (Int) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> IntArray.groupByTo(destination: M, keySelector: (Int) -> K, valueTransform: (Int) -> V): M

/** Use `IntArray.indexOf(element: Int)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun IntArray.indexOf(element: Int): Int

/** Use `IntArray.indexOfFirst(predicate: (Int) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun IntArray.indexOfFirst(predicate: (Int) -> Boolean): Int

/** Use `IntArray.indexOfLast(predicate: (Int) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun IntArray.indexOfLast(predicate: (Int) -> Boolean): Int

/** Use `IntArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val IntArray.indices: IntRange

/** Use `IntArray.intersect(other: Iterable<Int>)` to obtain `Set<Int>`.
 * @see kotlin.collections.intersect */
fun IntArray.intersect(other: Iterable<Int>): Set<Int>

/** Use `IntArray.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun IntArray.isEmpty(): Boolean

/** Use `IntArray.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun IntArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun IntArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> IntArray.isSortedBy(selector: (Int) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> IntArray.isSortedByDescending(selector: (Int) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun IntArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun IntArray.isSortedWith(comparator: Comparator<in Int>): Boolean

/** Use `IntArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Int) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> IntArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Int) -> CharSequence? = null): A

/** Use `IntArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Int) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun IntArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Int) -> CharSequence? = null): String

/** Use `IntArray.last()` to obtain `Int`.
 * @see kotlin.collections.last */
fun IntArray.last(): Int

/** Use `IntArray.last(predicate: (Int) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.last */
fun IntArray.last(predicate: (Int) -> Boolean): Int

/** Use `IntArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val IntArray.lastIndex: Int

/** Use `IntArray.lastIndexOf(element: Int)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun IntArray.lastIndexOf(element: Int): Int

/** Use `IntArray.lastOrNull()` to obtain `Int?`.
 * @see kotlin.collections.lastOrNull */
fun IntArray.lastOrNull(): Int?

/** Use `IntArray.lastOrNull(predicate: (Int) -> Boolean)` to obtain `Int?`.
 * @see kotlin.collections.lastOrNull */
fun IntArray.lastOrNull(predicate: (Int) -> Boolean): Int?

/** Use `IntArray.map(transform: (Int) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> IntArray.map(transform: (Int) -> R): List<R>

/** Use `IntArray.mapIndexed(transform: (index: Int, Int) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> IntArray.mapIndexed(transform: (index: Int, Int) -> R): List<R>

/** Use `IntArray.mapIndexedTo(destination: C, transform: (index: Int, Int) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> IntArray.mapIndexedTo(destination: C, transform: (index: Int, Int) -> R): C

/** Use `IntArray.mapTo(destination: C, transform: (Int) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> IntArray.mapTo(destination: C, transform: (Int) -> R): C

/** Use `IntArray.max()` to obtain `Int`.
 * @see kotlin.collections.max */
fun IntArray.max(): Int

/** Use `IntArray.max()` to obtain `Int?`.
 * @see kotlin.collections.max */
fun IntArray.max(): Int?

/** Use `IntArray.maxBy(selector: (Int) -> R)` to obtain `Int`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> IntArray.maxBy(selector: (Int) -> R): Int

/** Use `IntArray.maxBy(selector: (Int) -> R)` to obtain `Int?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> IntArray.maxBy(selector: (Int) -> R): Int?

/** Use `IntArray.maxByOrNull(selector: (Int) -> R)` to obtain `Int?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> IntArray.maxByOrNull(selector: (Int) -> R): Int?

/** Use `IntArray.maxOf(selector: (Int) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun IntArray.maxOf(selector: (Int) -> Double): Double

/** Use `IntArray.maxOf(selector: (Int) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun IntArray.maxOf(selector: (Int) -> Float): Float

/** Use `IntArray.maxOf(selector: (Int) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> IntArray.maxOf(selector: (Int) -> R): R

/** Use `IntArray.maxOfOrNull(selector: (Int) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun IntArray.maxOfOrNull(selector: (Int) -> Double): Double?

/** Use `IntArray.maxOfOrNull(selector: (Int) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun IntArray.maxOfOrNull(selector: (Int) -> Float): Float?

/** Use `IntArray.maxOfOrNull(selector: (Int) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> IntArray.maxOfOrNull(selector: (Int) -> R): R?

/** Use `IntArray.maxOfWith(comparator: Comparator<in R>, selector: (Int) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> IntArray.maxOfWith(comparator: Comparator<in R>, selector: (Int) -> R): R

/** Use `IntArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Int) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> IntArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Int) -> R): R?

/** Use `IntArray.maxOrNull()` to obtain `Int?`.
 * @see kotlin.collections.maxOrNull */
fun IntArray.maxOrNull(): Int?

/** Use `IntArray.maxWith(comparator: Comparator<in Int>)` to obtain `Int`.
 * @see kotlin.collections.maxWith */
fun IntArray.maxWith(comparator: Comparator<in Int>): Int

/** Use `IntArray.maxWith(comparator: Comparator<in Int>)` to obtain `Int?`.
 * @see kotlin.collections.maxWith */
fun IntArray.maxWith(comparator: Comparator<in Int>): Int?

/** Use `IntArray.maxWithOrNull(comparator: Comparator<in Int>)` to obtain `Int?`.
 * @see kotlin.collections.maxWithOrNull */
fun IntArray.maxWithOrNull(comparator: Comparator<in Int>): Int?

/** Use `IntArray.min()` to obtain `Int`.
 * @see kotlin.collections.min */
fun IntArray.min(): Int

/** Use `IntArray.min()` to obtain `Int?`.
 * @see kotlin.collections.min */
fun IntArray.min(): Int?

/** Use `IntArray.minBy(selector: (Int) -> R)` to obtain `Int`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> IntArray.minBy(selector: (Int) -> R): Int

/** Use `IntArray.minBy(selector: (Int) -> R)` to obtain `Int?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> IntArray.minBy(selector: (Int) -> R): Int?

/** Use `IntArray.minByOrNull(selector: (Int) -> R)` to obtain `Int?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> IntArray.minByOrNull(selector: (Int) -> R): Int?

/** Use `IntArray.minOf(selector: (Int) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun IntArray.minOf(selector: (Int) -> Double): Double

/** Use `IntArray.minOf(selector: (Int) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun IntArray.minOf(selector: (Int) -> Float): Float

/** Use `IntArray.minOf(selector: (Int) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> IntArray.minOf(selector: (Int) -> R): R

/** Use `IntArray.minOfOrNull(selector: (Int) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun IntArray.minOfOrNull(selector: (Int) -> Double): Double?

/** Use `IntArray.minOfOrNull(selector: (Int) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun IntArray.minOfOrNull(selector: (Int) -> Float): Float?

/** Use `IntArray.minOfOrNull(selector: (Int) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> IntArray.minOfOrNull(selector: (Int) -> R): R?

/** Use `IntArray.minOfWith(comparator: Comparator<in R>, selector: (Int) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> IntArray.minOfWith(comparator: Comparator<in R>, selector: (Int) -> R): R

/** Use `IntArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Int) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> IntArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Int) -> R): R?

/** Use `IntArray.minOrNull()` to obtain `Int?`.
 * @see kotlin.collections.minOrNull */
fun IntArray.minOrNull(): Int?

/** Use `IntArray.minWith(comparator: Comparator<in Int>)` to obtain `Int`.
 * @see kotlin.collections.minWith */
fun IntArray.minWith(comparator: Comparator<in Int>): Int

/** Use `IntArray.minWith(comparator: Comparator<in Int>)` to obtain `Int?`.
 * @see kotlin.collections.minWith */
fun IntArray.minWith(comparator: Comparator<in Int>): Int?

/** Use `IntArray.minWithOrNull(comparator: Comparator<in Int>)` to obtain `Int?`.
 * @see kotlin.collections.minWithOrNull */
fun IntArray.minWithOrNull(comparator: Comparator<in Int>): Int?

/** Use `IntArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun IntArray.none(): Boolean

/** Use `IntArray.none(predicate: (Int) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun IntArray.none(predicate: (Int) -> Boolean): Boolean

/** Use `IntArray.onEach(action: (Int) -> Unit)` to obtain `IntArray`.
 * @see kotlin.collections.onEach */
fun IntArray.onEach(action: (Int) -> Unit): IntArray

/** Use `IntArray.onEachIndexed(action: (index: Int, Int) -> Unit)` to obtain `IntArray`.
 * @see kotlin.collections.onEachIndexed */
fun IntArray.onEachIndexed(action: (index: Int, Int) -> Unit): IntArray

/** Use `IntArray.partition(predicate: (Int) -> Boolean)` to obtain `Pair<List<Int>, List<Int>>`.
 * @see kotlin.collections.partition */
fun IntArray.partition(predicate: (Int) -> Boolean): Pair<List<Int>, List<Int>>

/** Use `IntArray.plus(element: Int)` to obtain `IntArray`.
 * @see kotlin.collections.plus */
fun IntArray.plus(element: Int): IntArray

/** Use `IntArray.plus(elements: Collection<Int>)` to obtain `IntArray`.
 * @see kotlin.collections.plus */
fun IntArray.plus(elements: Collection<Int>): IntArray

/** Use `IntArray.plus(elements: IntArray)` to obtain `IntArray`.
 * @see kotlin.collections.plus */
fun IntArray.plus(elements: IntArray): IntArray

/** Use `IntArray.random()` to obtain `Int`.
 * @see kotlin.collections.random */
fun IntArray.random(): Int

/** Use `IntArray.random(random: Random)` to obtain `Int`.
 * @see kotlin.collections.random */
fun IntArray.random(random: Random): Int

/** Use `IntArray.randomOrNull()` to obtain `Int?`.
 * @see kotlin.collections.randomOrNull */
fun IntArray.randomOrNull(): Int?

/** Use `IntArray.randomOrNull(random: Random)` to obtain `Int?`.
 * @see kotlin.collections.randomOrNull */
fun IntArray.randomOrNull(random: Random): Int?

/** Use `IntArray.reduce(operation: (acc: Int, Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.reduce */
fun IntArray.reduce(operation: (acc: Int, Int) -> Int): Int

/** Use `IntArray.reduceIndexed(operation: (index: Int, acc: Int, Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.reduceIndexed */
fun IntArray.reduceIndexed(operation: (index: Int, acc: Int, Int) -> Int): Int

/** Use `IntArray.reduceIndexedOrNull(operation: (index: Int, acc: Int, Int) -> Int)` to obtain `Int?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun IntArray.reduceIndexedOrNull(operation: (index: Int, acc: Int, Int) -> Int): Int?

/** Use `IntArray.reduceOrNull(operation: (acc: Int, Int) -> Int)` to obtain `Int?`.
 * @see kotlin.collections.reduceOrNull */
fun IntArray.reduceOrNull(operation: (acc: Int, Int) -> Int): Int?

/** Use `IntArray.reduceRight(operation: (Int, acc: Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.reduceRight */
fun IntArray.reduceRight(operation: (Int, acc: Int) -> Int): Int

/** Use `IntArray.reduceRightIndexed(operation: (index: Int, Int, acc: Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.reduceRightIndexed */
fun IntArray.reduceRightIndexed(operation: (index: Int, Int, acc: Int) -> Int): Int

/** Use `IntArray.reduceRightIndexedOrNull(operation: (index: Int, Int, acc: Int) -> Int)` to obtain `Int?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun IntArray.reduceRightIndexedOrNull(operation: (index: Int, Int, acc: Int) -> Int): Int?

/** Use `IntArray.reduceRightOrNull(operation: (Int, acc: Int) -> Int)` to obtain `Int?`.
 * @see kotlin.collections.reduceRightOrNull */
fun IntArray.reduceRightOrNull(operation: (Int, acc: Int) -> Int): Int?

/** Use `IntArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun IntArray.reverse(): Unit

/** Use `IntArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun IntArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `IntArray.reversed()` to obtain `List<Int>`.
 * @see kotlin.collections.reversed */
fun IntArray.reversed(): List<Int>

/** Use `IntArray.reversedArray()` to obtain `IntArray`.
 * @see kotlin.collections.reversedArray */
fun IntArray.reversedArray(): IntArray

/** Use `IntArray.runningFold(initial: R, operation: (acc: R, Int) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> IntArray.runningFold(initial: R, operation: (acc: R, Int) -> R): List<R>

/** Use `IntArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Int) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> IntArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Int) -> R): List<R>

/** Use `IntArray.runningReduce(operation: (acc: Int, Int) -> Int)` to obtain `List<Int>`.
 * @see kotlin.collections.runningReduce */
fun IntArray.runningReduce(operation: (acc: Int, Int) -> Int): List<Int>

/** Use `IntArray.runningReduceIndexed(operation: (index: Int, acc: Int, Int) -> Int)` to obtain `List<Int>`.
 * @see kotlin.collections.runningReduceIndexed */
fun IntArray.runningReduceIndexed(operation: (index: Int, acc: Int, Int) -> Int): List<Int>

/** Use `IntArray.scan(initial: R, operation: (acc: R, Int) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> IntArray.scan(initial: R, operation: (acc: R, Int) -> R): List<R>

/** Use `IntArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Int) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> IntArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Int) -> R): List<R>

/** Use `IntArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun IntArray.shuffle(): Unit

/** Use `IntArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun IntArray.shuffle(random: Random): Unit

/** Use `IntArray.single()` to obtain `Int`.
 * @see kotlin.collections.single */
fun IntArray.single(): Int

/** Use `IntArray.single(predicate: (Int) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.single */
fun IntArray.single(predicate: (Int) -> Boolean): Int

/** Use `IntArray.singleOrNull()` to obtain `Int?`.
 * @see kotlin.collections.singleOrNull */
fun IntArray.singleOrNull(): Int?

/** Use `IntArray.singleOrNull(predicate: (Int) -> Boolean)` to obtain `Int?`.
 * @see kotlin.collections.singleOrNull */
fun IntArray.singleOrNull(predicate: (Int) -> Boolean): Int?

/** Use `IntArray.slice(indices: IntRange)` to obtain `List<Int>`.
 * @see kotlin.collections.slice */
fun IntArray.slice(indices: IntRange): List<Int>

/** Use `IntArray.slice(indices: Iterable<Int>)` to obtain `List<Int>`.
 * @see kotlin.collections.slice */
fun IntArray.slice(indices: Iterable<Int>): List<Int>

/** Use `IntArray.sliceArray(indices: Collection<Int>)` to obtain `IntArray`.
 * @see kotlin.collections.sliceArray */
fun IntArray.sliceArray(indices: Collection<Int>): IntArray

/** Use `IntArray.sliceArray(indices: IntRange)` to obtain `IntArray`.
 * @see kotlin.collections.sliceArray */
fun IntArray.sliceArray(indices: IntRange): IntArray

/** Use `IntArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun IntArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `IntArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun IntArray.sort(): Unit

/** Use `IntArray.sort(noinline comparison: (a: Int, b: Int) -> Int)` for its side effects.
 * @see kotlin.collections.sort */
fun IntArray.sort(noinline comparison: (a: Int, b: Int) -> Int): Unit

/** Use `IntArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun IntArray.sortDescending(): Unit

/** Use `IntArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun IntArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `IntArray.sorted()` to obtain `List<Int>`.
 * @see kotlin.collections.sorted */
fun IntArray.sorted(): List<Int>

/** Use `IntArray.sortedArray()` to obtain `IntArray`.
 * @see kotlin.collections.sortedArray */
fun IntArray.sortedArray(): IntArray

/** Use `IntArray.sortedArrayDescending()` to obtain `IntArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun IntArray.sortedArrayDescending(): IntArray

/** Use `IntArray.sortedBy(crossinline selector: (Int) -> R?)` to obtain `List<Int>`.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> IntArray.sortedBy(crossinline selector: (Int) -> R?): List<Int>

/** Use `IntArray.sortedByDescending(crossinline selector: (Int) -> R?)` to obtain `List<Int>`.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> IntArray.sortedByDescending(crossinline selector: (Int) -> R?): List<Int>

/** Use `IntArray.sortedDescending()` to obtain `List<Int>`.
 * @see kotlin.collections.sortedDescending */
fun IntArray.sortedDescending(): List<Int>

/** Use `IntArray.sortedWith(comparator: Comparator<in Int>)` to obtain `List<Int>`.
 * @see kotlin.collections.sortedWith */
fun IntArray.sortedWith(comparator: Comparator<in Int>): List<Int>

/** Use `IntArray.subtract(other: Iterable<Int>)` to obtain `Set<Int>`.
 * @see kotlin.collections.subtract */
fun IntArray.subtract(other: Iterable<Int>): Set<Int>

/** Use `IntArray.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun IntArray.sum(): Int

/** Use `IntArray.sumBy(selector: (Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun IntArray.sumBy(selector: (Int) -> Int): Int

/** Use `IntArray.sumByDouble(selector: (Int) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun IntArray.sumByDouble(selector: (Int) -> Double): Double

/** Use `IntArray.sumOf(selector: (Int) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun IntArray.sumOf(selector: (Int) -> Double): Double

/** Use `IntArray.sumOf(selector: (Int) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun IntArray.sumOf(selector: (Int) -> Int): Int

/** Use `IntArray.sumOf(selector: (Int) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun IntArray.sumOf(selector: (Int) -> Long): Long

/** Use `IntArray.sumOf(selector: (Int) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun IntArray.sumOf(selector: (Int) -> UInt): UInt

/** Use `IntArray.sumOf(selector: (Int) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun IntArray.sumOf(selector: (Int) -> ULong): ULong

/** Use `IntArray.sumOf(selector: (Int) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun IntArray.sumOf(selector: (Int) -> BigDecimal): BigDecimal

/** Use `IntArray.sumOf(selector: (Int) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun IntArray.sumOf(selector: (Int) -> BigInteger): BigInteger

/** Use `IntArray.take(n: Int)` to obtain `List<Int>`.
 * @see kotlin.collections.take */
fun IntArray.take(n: Int): List<Int>

/** Use `IntArray.takeLast(n: Int)` to obtain `List<Int>`.
 * @see kotlin.collections.takeLast */
fun IntArray.takeLast(n: Int): List<Int>

/** Use `IntArray.takeLastWhile(predicate: (Int) -> Boolean)` to obtain `List<Int>`.
 * @see kotlin.collections.takeLastWhile */
fun IntArray.takeLastWhile(predicate: (Int) -> Boolean): List<Int>

/** Use `IntArray.takeWhile(predicate: (Int) -> Boolean)` to obtain `List<Int>`.
 * @see kotlin.collections.takeWhile */
fun IntArray.takeWhile(predicate: (Int) -> Boolean): List<Int>

/** Use `IntArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Int>> IntArray.toCollection(destination: C): C

/** Use `IntArray.toHashSet()` to obtain `HashSet<Int>`.
 * @see kotlin.collections.toHashSet */
fun IntArray.toHashSet(): HashSet<Int>

/** Use `IntArray.toList()` to obtain `List<Int>`.
 * @see kotlin.collections.toList */
fun IntArray.toList(): List<Int>

/** Use `IntArray.toMutableList()` to obtain `MutableList<Int>`.
 * @see kotlin.collections.toMutableList */
fun IntArray.toMutableList(): MutableList<Int>

/** Use `IntArray.toMutableSet()` to obtain `MutableSet<Int>`.
 * @see kotlin.collections.toMutableSet */
fun IntArray.toMutableSet(): MutableSet<Int>

/** Use `IntArray.toSet()` to obtain `Set<Int>`.
 * @see kotlin.collections.toSet */
fun IntArray.toSet(): Set<Int>

/** Use `IntArray.toSortedSet()` to obtain `SortedSet<Int>`.
 * @see kotlin.collections.toSortedSet */
fun IntArray.toSortedSet(): SortedSet<Int>

/** Use `IntArray.toTypedArray()` to obtain `Array<Int>`.
 * @see kotlin.collections.toTypedArray */
fun IntArray.toTypedArray(): Array<Int>

/** Returns an array of type UIntArray, which is a copy of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toUIntArray */
fun IntArray.toUIntArray(): UIntArray

/** Use `IntArray.union(other: Iterable<Int>)` to obtain `Set<Int>`.
 * @see kotlin.collections.union */
fun IntArray.union(other: Iterable<Int>): Set<Int>

/** Use `IntArray.withIndex()` to obtain `Iterable<IndexedValue<Int>>`.
 * @see kotlin.collections.withIndex */
fun IntArray.withIndex(): Iterable<IndexedValue<Int>>

/** Use `IntArray.zip(other: Array<out R>)` to obtain `List<Pair<Int, R>>`.
 * @see kotlin.collections.zip */
fun <R> IntArray.zip(other: Array<out R>): List<Pair<Int, R>>

/** Use `IntArray.zip(other: IntArray)` to obtain `List<Pair<Int, Int>>`.
 * @see kotlin.collections.zip */
fun IntArray.zip(other: IntArray): List<Pair<Int, Int>>

/** Use `IntArray.zip(other: Array<out R>, transform: (a: Int, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> IntArray.zip(other: Array<out R>, transform: (a: Int, b: R) -> V): List<V>

/** Use `IntArray.zip(other: Iterable<R>)` to obtain `List<Pair<Int, R>>`.
 * @see kotlin.collections.zip */
fun <R> IntArray.zip(other: Iterable<R>): List<Pair<Int, R>>

/** Use `IntArray.zip(other: Iterable<R>, transform: (a: Int, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> IntArray.zip(other: Iterable<R>, transform: (a: Int, b: R) -> V): List<V>

/** Use `IntArray.zip(other: IntArray, transform: (a: Int, b: Int) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> IntArray.zip(other: IntArray, transform: (a: Int, b: Int) -> V): List<V>
